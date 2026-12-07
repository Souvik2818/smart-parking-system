package com.parking.service.impl;

import java.io.IOException;
import java.net.URL;

import javax.servlet.http.HttpServletResponse;

import org.springframework.stereotype.Component;

import com.lowagie.text.Chunk;
import com.lowagie.text.Document;
import com.lowagie.text.DocumentException;
import com.lowagie.text.Element;
import com.lowagie.text.Font;
import com.lowagie.text.FontFactory;
import com.lowagie.text.Image;
import com.lowagie.text.PageSize;
import com.lowagie.text.Paragraph;
import com.lowagie.text.Phrase;
import com.lowagie.text.Rectangle;
import com.lowagie.text.pdf.PdfPCell;
import com.lowagie.text.pdf.PdfPTable;
import com.lowagie.text.pdf.PdfWriter;
import com.parking.model.Booking;
import com.parking.service.InvoiceGenerator;

@Component
public class InvoiceGeneratorImpl implements InvoiceGenerator {

    public void generate(HttpServletResponse response, Booking booking) throws IOException, DocumentException {
        Document document = new Document(PageSize.A4);
        PdfWriter.getInstance(document, response.getOutputStream());
        document.open();

       
        try {
            Image logo = Image.getInstance(new URL("https://media.istockphoto.com/id/1349223345/vector/car-parking-vector-icon-parking-sign.jpg?s=612x612&w=0&k=20&c=vU7b48VYPukuwPhEvwOm8pKfizX3XLi3EGOrWMiYg2g=")); // Replace with your actual logo URL
            logo.scaleToFit(100, 100);
            logo.setAlignment(Image.ALIGN_CENTER);
            document.add(logo);
        } catch (Exception e) {
            // Optional: fallback or skip
        }

        // Title
        Font titleFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 22);
        Paragraph title = new Paragraph("A&S Parking Invoice", titleFont);
        title.setAlignment(Paragraph.ALIGN_CENTER);
        title.setSpacingBefore(10);
        title.setSpacingAfter(20);
        document.add(title);

      
        // Booking Info Table
        PdfPTable table = new PdfPTable(2);
        table.setWidthPercentage(100f);
        table.setSpacingBefore(10f);
        table.setSpacingAfter(10f);
        table.setWidths(new float[]{2f, 4f});

        addTableRow(table, "Booking ID", booking.getBookingId());
        addTableRow(table, "Customer Name", booking.getUser().getUserName());
        addTableRow(table, "Slot Number", booking.getParkingSlot().getSlotNumber());
        addTableRow(table, "Check-In", booking.getCheckInTime().toString());
        addTableRow(table, "Check-Out", booking.getCheckOutTime().toString());
        addTableRow(table, "Status", booking.getStatus());
        addTableRow(table, "Total Price", "₹" + booking.getPaymentAmount());

        document.add(table);

        // Footer
        Paragraph thanks = new Paragraph("Thank you for choosing our Parking Service.", FontFactory.getFont(FontFactory.HELVETICA_OBLIQUE, 12));
        thanks.setAlignment(Element.ALIGN_CENTER);
        document.add(thanks);

        document.close();
    }

    private void addTableRow(PdfPTable table, String label, String value) {
        Font labelFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 12);
        Font valueFont = FontFactory.getFont(FontFactory.HELVETICA, 12);

        PdfPCell cell1 = new PdfPCell(new Phrase(label, labelFont));
        PdfPCell cell2 = new PdfPCell(new Phrase(value != null ? value : "-", valueFont));

        cell1.setBorder(Rectangle.NO_BORDER);
        cell2.setBorder(Rectangle.NO_BORDER);

        table.addCell(cell1);
        table.addCell(cell2);
    }
}