Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FD62606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rPOkgmrE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Sl9Fc+hB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ABeWMRw2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=upZ2j45AcpwdTeeKdimzffbqVWCWhiPa0UMrt/+R8i4=; b=rPOkgmrEOXy/U6
	/u4HSnAv/KPZvExO2YDD+m4skneVd2xCd/VUPW7rOmPhG5wNfOjJubwh5OOutXJxD6Yr7DDB/YTzR
	IqxxSXozFkVteUwnldkKYaoJTMxICLtPRPqkNy8XL1EfC6XkucZmFERRJS8T7MKn6gSRpN3owZeYB
	3UOz4FLf9BYT0QDcvXPFfTVgk1xXY9uZUWtdAOD6zShyg/nhaaTpK1Q5D76G0UbQk5UdKc3JLcEht
	fdyj7REY9t4yIpk/39M9PQqppM6za9ld7fEiocZY3F6Oj2Hdc6D3n3YZLcpyZppjsYdgK6ZFjC0eV
	KGzPci9SXlLBaIAwRLww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQXx-0000000HYDN-0xjl;
	Fri, 04 Dec 2026 10:29:45 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQXa-0000000HXtM-3Bkx
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 10:29:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=upZ2j45AcpwdTeeKdimzffbqVWCWhiPa0UMrt/+R8i4=; b=Sl9Fc+hBdu6FWMatWEONcbVmV7
	0d36fMLNuz5YgBF6BTZ/SvroZHXM/CoZG7Z0CSCBepmZVTfefHP6oeRBQ2nsiTZ/OsBAWe1BWu3y3
	w56zwRKeKStu1mhwdB+7J1C91zHfkOeFu7wOqm8BKp56NtdUWsGHlT2TUbg0iMfZwhSbepZJAoc4O
	Hr0xBDI8oTX/j11jk+Jp56Z+qdTvDmEmHQfwE08pH3LFnxnZY03U8vD33bGCUNK9Y+/+a4/RWnMk/
	C0guMjEYykm/vw3UgVNlm2d6xH8FEyOyszGTOGDF5ZbkQL9/i4LGy2c10ydq3PDEFWR5XanEkZT6w
	AZUK+3gQ==;
Received: from mail-ot1-x335.google.com ([2607:f8b0:4864:20::335])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQXX-0000000EGFY-1lDL
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:29:20 +0000
Received: by mail-ot1-x335.google.com with SMTP id 46e09a7af769-862df509ccbso532108a34.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380157; x=1796984957; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=upZ2j45AcpwdTeeKdimzffbqVWCWhiPa0UMrt/+R8i4=;
        b=ABeWMRw2HPLhnI0kV/0YpZvXZp4IMVlc6x0mdu0xnwbzEV48vMvLIVz9W8EY0zqmgl
         IUadXxBJBWqqUJnIrwkw74Tuna/jgAr7tEFcorgUbF9hpSfqWE/tPiR4d5d8euOIPeGn
         XMbQnKK0QsxmPi6DEYfoOdWrcugDTcSwK+T1Y3A6RfmgKExDQB4bP+serDHKOh4+SZ9H
         ie/XReAzI7QTmMNxQXvLH6gFn0/SzeLvDNeoDOtM8F2cZNQ01oGCqupYGgi2UkhIFq29
         Pp/uFuTKUBHurgEloKY/wdmhFoUg0NaH+unQTCb4pylEAcnAtf5RR1U82lwgFdV9WBIF
         BnLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380157; x=1796984957;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=upZ2j45AcpwdTeeKdimzffbqVWCWhiPa0UMrt/+R8i4=;
        b=V7Ddw8QWVN36lgJvrF8fb6HYwoMr5TjrXptQSU0ox4zCOzmNEw5ZidQljdKTH5JrvZ
         JCcpO1/l+zqvZW8tC2ST508kgAh7qw41LoOtBITpSqmrZCNaRdTOnovNvtdVlw9+Qxx2
         qTP+rPsGGq+dz+2F1A3bj9q0nH4oQcOW9ajMyksKbuKhA0WTHRzC6H6XKP5xOyLg/6wv
         Kbxzr0yeWnOISAbjMZWbKUHv08hAKFrnjQGwrQ3JbB0JsT8sAO5h7XRbtQy2t3DqSt/j
         EFTf8MAaCuHyKdga6o5dMLlGCKiJCfauooTskgCA33qzcHdLxFrz0thPD81hHsOoxNrY
         avTw==
X-Forwarded-Encrypted: i=1; AL+hErHc35x9y87zmgFtjnzlj8BF4Tr9eCfoOR2a8m2vISbhVrsBocdSZXpr/2o1t6MGUeaz4YWD9cEWhOiTQH4Klqer@lists.infradead.org
X-Gm-Message-State: APuU4Z9SEb0+g9xxBr74ZwaEtpc5FF3CfeBaAKhiL5EFi0WRzMRwNB1E
	a13ka2+gaKD6xA7NBNw8d39XaBH08m26Dfl8C1h22i4Aj3UdPh9a5fNp
X-Gm-Gg: AZFdTZfqr6D+PSpxEXcQGtpmjnCkvlFSt0QA4uQPOwjnFu4gaLxU1yG4tZwsmZ4RZFo
	z/UzvQ7hwEAPKxPjpAWMa0ZGa20gFfLLkoa6R1QveOaUCoY1jXhOq3KrQkiFj2FtdxbVVebKgkr
	AnTEnESzKELKjHFys3wnzc8dFOb7Ej2xkYSuGhTswIDcU5NVb6iOHl3WJbiy+Hfab9MD5eFae9t
	fiH2Lliy3Nglh4DEEIA141D/jKqGUcza9nWXqfBFw9BCYl2pPTPpMDlkMgIrT72FMab0CRT7wAA
	Ajckjl6yvqIomO6kL5ZPmiqsWlc1n020yG3NllOrhjwAdZCzsx3iioa9Kzfcm67Hw9lrP8HW8MN
	7caM2edOxP6RPvPRWNQcuMrk4CrAlCpvG+H6vcFJWEho/ojNE3j7SdWgE4Q6MVarBpMHPsrlGua
	Rh6dsPaW5OrBHVLm2Jq3APTbs8CtG6kmgM70RStUJGSaFjJS2b5USFq8DXpxofnqbj/mXe04CRM
	OAmYlU2vkp8qOMp3Yxav2iprUUd45n7jq26M3OC8DHBB8SjpD3AmPhONBMOIRhqc3fy+HTQoyKP
	6Brz9Yg6aGOfuzJOCPyNM6UOT7eaRc+xxzV2Ne5GaaUgkXT1jrWfBp9K2ETkB0onEv/HPngQsRC
	xwsBD712h3OxYeQlGKbcEOynrqZLqNipi7CZDAhxUjjbD1kbNerrcbXbMfWxkQbbyYzCdhqtZZq
	XcuTn7pd8caRM6uJKfxPpCVlbvoIvUoPKGhcqWf3WaU3MOuKySUSjd7g==
X-Received: by 2002:a05:6830:2b08:b0:862:bda5:b876 with SMTP id 46e09a7af769-863f89eb9a8mr1790074a34.12.1796380157227;
        Fri, 04 Dec 2026 02:29:17 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:16 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:53 -0700
Subject: [PATCH v10 08/11] serial: 8250_dw: configure the Allwinner H616
 UART
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-8-1a9fb4f79635@gmail.com>
References: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
In-Reply-To: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_102919_369293_04BC42E4 
X-CRM114-Status: GOOD (  17.90  )
X-Spam-Score: 0.1 (/)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

H616 has 256-byte transmit and receive FIFOs, but its optional DesignWare
component parameter register reads as zero. Generic 16550 probing leaves
the port using the 16-byte FIFO configuration and its trigger-level table.

Keep PORT_16550A and supply the fixed FIFO depth through platform data.
The 8250 core derives the transmit load from that depth. Use the shared
DesignWare receive-trigger setup to describe the 1, 64, 128 and 254-byte
thresholds, with the normal half-full FCR setting selecting 128 bytes.

Advertise automatic flow control so CRTSCTS enables MCR.AFCE, matching the
DesignWare termios path for hardware CTS handling.

Select this configuration through the platform setup callback. H616
has debug-divisor and RS485 control registers overlapping the optional
DesignWare feature probes. Use the fixed configuration with BUSY-safe
integer divisor programming and software RS485 handling.

Keep the UART clock enabled during termios changes with SKIP_SET_RATE.
Its clock is a gate on the shared APB2 source rather than an independent
baud-rate generator.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a20adb38e046..7695755666bc 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -63,6 +63,7 @@
 struct dw8250_platform_data {
 	u8 usr_reg;
 	u32 cpr_value;
+	unsigned int fifo_size;
 	unsigned int quirks;
 	int (*setup)(struct uart_port *p);
 };
@@ -657,6 +658,31 @@ static int dw8250_setup(struct uart_port *p)
 	return dw8250_setup_dma(p);
 }
 
+static int dw8250_sunxi_setup(struct uart_port *p)
+{
+	struct dw8250_data *data = to_dw8250_data(p->private_data);
+	struct uart_8250_port *up = up_to_u8250p(p);
+	int ret;
+
+	p->type = PORT_16550A;
+	p->flags |= UPF_FIXED_TYPE;
+	p->fifosize = data->pdata->fifo_size;
+
+	up->capabilities = UART_CAP_FIFO | UART_CAP_NOTEMT | UART_CAP_AFE;
+
+	ret = dw8250_setup_rxtrig(p);
+	if (ret)
+		return ret;
+
+	/* Use software RS485 with the Allwinner register layout */
+	p->rs485_config = serial8250_em485_config;
+	p->rs485_supported = serial8250_em485_supported;
+	up->rs485_start_tx = serial8250_em485_start_tx;
+	up->rs485_stop_tx = serial8250_em485_stop_tx;
+
+	return 0;
+}
+
 static int dw8250_probe(struct platform_device *pdev)
 {
 	struct uart_8250_port uart = {}, *up = &uart;
@@ -880,6 +906,13 @@ static const struct dw8250_platform_data dw8250_dw_apb = {
 	.usr_reg = DW_UART_USR,
 };
 
+static const struct dw8250_platform_data dw8250_h616_data = {
+	.usr_reg = DW_UART_USR,
+	.fifo_size = 256,
+	.quirks = DW_UART_QUIRK_SKIP_SET_RATE,
+	.setup = dw8250_sunxi_setup,
+};
+
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
 	.quirks = DW_UART_QUIRK_OCTEON,
@@ -931,6 +964,7 @@ static const struct dw8250_platform_data dw8250_tda54 = {
 
 static const struct of_device_id dw8250_of_match[] = {
 	{ .compatible = "snps,dw-apb-uart", .data = &dw8250_dw_apb },
+	{ .compatible = "allwinner,sun50i-h616-uart", .data = &dw8250_h616_data },
 	{ .compatible = "cavium,octeon-3860-uart", .data = &dw8250_octeon_3860_data },
 	{ .compatible = "marvell,armada-38x-uart", .data = &dw8250_armada_38x_data },
 	{ .compatible = "renesas,rzn1-uart", .data = &dw8250_renesas_rzn1_data },

-- 
2.53.0


