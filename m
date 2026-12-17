Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F6A860A260B
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YFSxmzm3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fIu8bm8P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kGLy5c8DT3F3eVuDTJoF5+B1mvaiHIUeQGCxmlQbLS0=; b=YFSxmzm3D1cW0H
	C6TrM0X+ugm67dzTIrj4svhM/TDhoBA1VYKf+85alX91gswrr34sHoDeLkRQxIgjiWcgEox1Umsuw
	Uhgpe/KVo9xi8TdKqynjRo/kwPRG+idV83eMiYbeMnTfax9EqFwYtT0BaIddlF+0jsl+URkTycPlg
	9Ja+JvT2CV4PeY+SjHHXZEZKtzSb/g8dL+qGR3nPlGcqdwzjB/JetRbfTDjIAG4Y+CmZqPx0AI+dZ
	Yt2yvIwh9wjka6F5c8YoJLPkcCynO+o+5rYidbPIWauCgchk87nLK+gIiLr4Y604aiM6nwN0GczkX
	IgEuye0sjvKkvX2tBptQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGgy-00000000Bz1-1Wal;
	Thu, 17 Dec 2026 18:59:04 +0000
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGgo-00000000Bqm-003f
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:58:55 +0000
Received: by mail-ot1-x32c.google.com with SMTP id 46e09a7af769-864d8135184so609373a34.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533933; x=1798138733; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kGLy5c8DT3F3eVuDTJoF5+B1mvaiHIUeQGCxmlQbLS0=;
        b=fIu8bm8PQvPcnMkDnnkYqQVoMljoXQeSpWGZwEb8F3XgvEPfNujSzYU8IPRLqk/Mn4
         5EX7Bbiv8JOLo6Dys1LABcM5HmizyB4NuRlGock/09YS9Sa9WzWfDKlBmZS0J8ZMgb4Z
         Zfosfo2i6AHkEpAsN9GtLgAN6/pCCTdAWEXunR8iX1PN8ER/Qsvc9pHrssky20RUC6Cb
         equ0M3pmK+U19qK4wt44sNS5y4hQUFxqhokoxHe4E09MGfp2vi6s+h92p9zrXUHL4RwU
         AAGmtkGfrvBbQAB7E2nvmjmDt9azpFtpwaXMHlEtsknrUu+zSTKJG8FzpuLYvK9Ao+qK
         lfZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533933; x=1798138733;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kGLy5c8DT3F3eVuDTJoF5+B1mvaiHIUeQGCxmlQbLS0=;
        b=KTWVhwprkKL8+8WfNWXQtxqpZEBWAOWkHyGv7UuXyJ8NoYgeJXN2FqeGpOSjUv0583
         czDIfs+3KCDaVZTexsDN1szjDokZzLfT/IMjWkzzOgy1MvfmrP6iyHNpLfd8NbLZmb7H
         d0XvN5TAc8h7aTgAu14y+jNGjXL8r0E341fNsirxpfNBZMtBgIrViEIJjrhKdpBS1s3S
         sryGmXJMss9tADhPvKFPqGPgyVN5NKzW8PJphZxbySxJxILfucYf0GgdmbEIcKbdewgm
         rfizm9vx9q4yCy5VwG/0x2b8I6DtBne0/xUE+S3GtBDzUJ5HkohKU/w14N2ABvwnXvX5
         C7nQ==
X-Forwarded-Encrypted: i=1; AL+hErEjPNIgDnUq8wymaGO8ep+FuwYcq1ZZZ/Q+SbKuw2WXtOs1FEWBPkZ4tSVaEniglhnmpKcCGbM0N48DgK7p/fAQ@lists.infradead.org
X-Gm-Message-State: AB4q+uESG6R5Ri4ajdvdKO8JBci8ntHEcSxT14evzGQ8lrxsK3KSKk0/
	yy/TaF4Nl7WMqnbjKkZCj7ktBHvGcYcutyOB0wJSvBq3VID6BVMeP4nT74/QfX5dQds=
X-Gm-Gg: AZFdTZe1VPZo9NC2EdrqA1MNADs8FZ9nPDrHX4sAV4XdLUIG3L15BUAe1ZzcmbS9CFd
	GUWnooNYIqUh2ESUII1AR/OgmuVIsBHthIxF1+8bT4+MHu5DwEP0/KuPEDnFRShunXDCE7VcL+L
	Dw4srS6EpTxBe4ulgPpxn7LEI5cUwwf70yNh71OZOtlCg1sccAT6/PPvIW+aEqohw73omcInqlH
	nK+3TdfvUKi7xByuavOcm3YU0rmEH3EjrqMiRno3D3fEorY/FEJoVS4SqZNfAEDvAddBIfaFbU3
	dVmG2h1iYetZHGvvRMI8qBxfjKQxrTLWdlOabwDcKrkase7wVBZ+iM530x/bJRGjn2wMszumqeX
	WYchc8O+KfJaP7oKctccp97XhJrBVWEVHKDVRDi7TxUK3GzsnUXtzuLcJLQ9lV5p2SIEIk5/x6E
	vcZfTXU4oGziexabRguCQBmSttQvpQQZtMATpG1TOoMHXpCZ1LMBjGX2O3UPVJmuSei5GdQa+nF
	yH2+FaA9i4tUH+ZB1gMvBYNrIvHfaRtvb2Wsx8H6KMg/6NGo5Jm0o/MB6sEzbqRQoHtcC9Maya3
	ustniWJ0kZ8YYpQl5waURSVbYPxHLJ17m/wBktr58Cw7L8tDdME39QeXoCZhdaYGkDE13H2/mXJ
	riUSdDtnKh3yTghUdQfr+m6HsVSrk2R1jlqAFclXyadxJnMANMsIe5WdePX4LGiFqhNM3FKg/ou
	x/SAzN8h46T6yy0Luekw2diVM/J/SCfvt+X5kbulRuSEAvmRz0rrWshLqf6KvIXSixjrfGjw38z
	Xfk
X-Received: by 2002:a05:6830:91b:b0:862:e9e6:6297 with SMTP id 46e09a7af769-86630421af4mr2196251a34.18.1797533933256;
        Thu, 17 Dec 2026 10:58:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:43 -0700
Subject: [PATCH v15 12/12] serial: 8250_dw: configure RX trigger thresholds
 for Octeon
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-12-61903c94db4a@gmail.com>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_105854_053983_4F1FFC38 
X-CRM114-Status: GOOD (  15.06  )
X-Spam-Score: -1.9 (-)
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

Octeon uses the DesignWare receive-trigger mapping with a 64-byte FIFO,
giving thresholds of 1, 16, 32 and 62 bytes. Its setup bypasses
dw8250_setup_port(), so it does not install the common trigger callbacks.
PORT_OCTEON also has no static trigger table, so rx_trig_bytes is not
exposed.

Supply the fixed depth from platform data when firmware has not provided
one and initialize the common trigger table before port registration.
This makes rx_trig_bytes available while preserving the Octeon port type
and register accessors.

Firmware can supply a depth for which a trigger would be zero or too
large for the table. Keep accepting such ports as before and skip the
optional trigger controls rather than failing UART registration.

Select DMA before filling in the default depth, as before when the 8250
core supplied that default during registration. Thus the new trigger
setup preserves which ports attach DMA and their existing burst sizes.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index ac93e47f152c..0723f224aae6 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -702,6 +702,28 @@ static int dw8250_setup(struct uart_port *p)
 	return dw8250_setup_dma(p);
 }
 
+static int dw8250_octeon_setup(struct uart_port *p)
+{
+	struct dw8250_data *data = to_dw8250_data(p->private_data);
+	int ret;
+
+	/* Preserve DMA selection before supplying the fixed FIFO depth */
+	ret = dw8250_setup_dma(p);
+	if (ret)
+		return ret;
+
+	p->fifosize = p->fifosize ?: data->pdata->fifo_size;
+
+	/* Keep the port usable even if its firmware depth precludes rx_trig_bytes. */
+	ret = dw8250_setup_rxtrig(p);
+	if (ret == -EINVAL) {
+		dev_warn(p->dev, "Skipping RX triggers for FIFO size %u\n", p->fifosize);
+		return 0;
+	}
+
+	return ret;
+}
+
 static int dw8250_sunxi_setup(struct uart_port *p)
 {
 	struct dw8250_data *data = to_dw8250_data(p->private_data);
@@ -982,8 +1004,9 @@ static const struct dw8250_platform_data dw8250_sunxi_fcc_data = {
 
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
+	.fifo_size = 64,
 	.quirks = DW_UART_QUIRK_OCTEON,
-	.setup = dw8250_setup_dma,
+	.setup = dw8250_octeon_setup,
 };
 
 static const struct dw8250_platform_data dw8250_armada_38x_data = {

-- 
2.53.0


