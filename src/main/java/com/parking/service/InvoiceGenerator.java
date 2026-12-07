// package: com.parking.service
package com.parking.service;

import java.io.IOException;

import javax.servlet.http.HttpServletResponse;

import com.lowagie.text.DocumentException;
import com.parking.model.Booking;

public interface InvoiceGenerator {
    void generate(HttpServletResponse response, Booking booking) throws IOException, DocumentException;
}