Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A84606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:24:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ti17YZfe;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FxIrmcBY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IhJw957fMLbg79BZcyOsa5SALxFJ6BSjdPy/0CoUCrg=; b=Ti17YZfe3tjIgm
	+UaKM8sJwhqLU+cgRPlkMB87yztjnjFXjmXEJQMb3l7AGmayAw3XRY0tWDsGRCOU4QSdU/CvIW8QD
	hdYd3zWKPp0JDwS4oPkOK1oT1M59iMTIITYk9jdO9MbMTs8idGvhxLEvSy0qrcZrHxKKn0Qaao4id
	wTyxc6NuQ4ql1q3fQmBqjXSPKg2QSOPkCEbQoZHZ8MnsukCyzf30LHE0Aalhbu7eO0ZK+NSlnn8+s
	JPY/HVlZHybuFQc1u107juyMPjfMg8TCvliptbV1urOKCRqjCVs3Du+Kl7WPYSf1HyrfhXPTnqmGV
	hJfcpIuh0vsA7rd9HTgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaNq-0000000EK8K-0vZA;
	Thu, 10 Dec 2026 09:24:14 +0000
Received: from mail-ot1-x334.google.com ([2607:f8b0:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaNX-0000000EJli-2bLB
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:23:57 +0000
Received: by mail-ot1-x334.google.com with SMTP id 46e09a7af769-8633b750a12so978896a34.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 01:23:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894634; x=1797499434; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IhJw957fMLbg79BZcyOsa5SALxFJ6BSjdPy/0CoUCrg=;
        b=FxIrmcBYb2qEf0kotIB9JiGBhzgHeFuzrA4vuxZwbBuzd0ubdkhAXtyckmlfE6Dxyh
         oR/URYFetvQvk7VZpSsrlXkTq+g5JDpCNoOeWOhhk87H/ui09O5W2GF+Nw+Aus6h5iJT
         IvyA2YSZvo/5fYwOFo/RMt42XtyAVYo1tsXTj3FZlI2JWeXaiIBg7ttsGJYGa41z1cvp
         IJR3sx5cNj8vvMe+JSaVSzmTlrC0xvhy/NQ3ZVzqYuAWG8//dPeInn5v+SzW4GM8HBDG
         Ts81zJAs23FrPnksSP6aad2pwCGlFohKDgkYbnHFPpK1TIWLUDh6CB05q02d67Wcd7/E
         AwqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894634; x=1797499434;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IhJw957fMLbg79BZcyOsa5SALxFJ6BSjdPy/0CoUCrg=;
        b=Snp68kC/xHzObxaxbP0xAjAVdqjffHHDrM3UFND/X/mcErsi4JwWOIogPW6blFApRa
         TSUmLmBI1FKvlut/Kgizf6cvCIlE98xuNH/HRzKe87rS7RK+oEw/CemoYWGPwzQMMukI
         xjJdNfIyXHc4VJ9UfmZO9jLIUi2kduWuQjcaXxslCLwnsYaFjL467zg78AZf53SiIZQB
         46aKNwZY3oojmoTDi/wIw9JkiIbgNC6/u1ngjlX+r7utIrNj0rsBBEuhF2PB6itunYy5
         r/hmd6Up8eSwqmcyOBJIpZWdsibBnGgDMx/JRW9FY61gBlMe06UvhxcdMG3RBCtG61jh
         xXbg==
X-Forwarded-Encrypted: i=1; AL+hErFpc8VniGReS3aoW/0yk+38H+d/ADiZZV1F28c5r+/29oOWoPSxuMMQCKJaJenOdJFePgFCUPxTvrGqV+rLCUAO@lists.infradead.org
X-Gm-Message-State: APuU4Z/GVdFU76NHcsdvzmH44dTTecRMZwkvbTy5dYyrUzCZObql6sPT
	4QgSsMYA2KX8fmOg+lNTFEQm4DDdKw+7L/JRpYhq3IdpYsm8IZ8II3Qv
X-Gm-Gg: AZFdTZfbLgkjMo+PIaAUwogAN2j5vp6p78cKkhyBUAM0zItlBHj+tqOxKLfoUDHfdd1
	U6Q+IWY7U2qgoAphWvHcRn+BPLEE0vgXoxFy1SNGm841xsBKL+RjOhI+Mpe01lLvZ4Ntfi9GrWt
	+HaLMwI8A346R0AmLlfqIRBFE0aPWIeAiQHksKugbs/Hq0WTSggx5lxRi3L9GYWfPy+gBH3e3j7
	c0aS3pvliXKfCWzpMWCe62h9c3qSLftkQAbIU2OkNP0VbTwc6zs1R4iCa1pDF9rkRwhDS6GyNxS
	dtD3DiYUxc+OOGdkHb+b/AxPqI8jxaAmSXp/2R9QG2Tc6wzoILedIRujemr4Pd3pSs7Ur/XNN9p
	IkG7fz1XpG5l8/Zi6MXpnr9K+wXjgdb+uwzymKitxNRZKqdb5+f5ox+tqtIFCmJ/adpMoiShvyj
	nIP5Df0gVyhKXlvnF/hhOrgrBjQ0P6/4lnc2lCmhCxolPoJXPk0aAn16n/qWgg28JaMy0Qs46VG
	uG4BYndBJdTKoz59o7OWtZ7jJDTZ8GujdzZEXWhvJ0URsRZ/KFm1wRyTfoUgX+YXOklmfZ7pvNR
	FYLeiC28Osa2o+wodGRJzmudepk1E8pSRaVwvLxdtMjY1mQkL1910oFUdpE/hjZWQTxchOujARE
	6cf9YozXRNSC2tIqjSlbE0s6X/xaSyXdc0BfpIT235+MNSJNeDbvVzS+ILbIKFzthcRk4kThCMl
	ZDvsh9ik8tgCzY6U3Ef6d75R0C2aIi87fvAnpDW61x2/+A+Psvj1dMFO6DoCYtw86gbA0OMJyqQ
	Bo=
X-Received: by 2002:a05:6830:6815:b0:864:5046:a40c with SMTP id 46e09a7af769-8645046a4c0mr1336632a34.30.1796894634363;
        Thu, 10 Dec 2026 01:23:54 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:03 -0700
Subject: [PATCH v11 04/11] serial: 8250: share the RX trigger conversion
 helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-4-fe3dc3b3570c@gmail.com>
References: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
In-Reply-To: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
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
X-CRM114-CacheID: sfid-20261210_012355_706881_A591F60A 
X-CRM114-Status: GOOD (  14.49  )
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

Drivers can supply receive-trigger thresholds through the RX trigger
callbacks without adding a legacy port type to uart_config[]. Extract the
threshold search into serial8250_bytes_to_fcr() so those drivers can use
the same conversion as the generic 8250 implementation.

Keep the implementation in 8250_port.c and share it within 8250_base.
Include the unsupported-table check and preserve the existing nearest-lower
selection and highest-encoding fallback.

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  2 ++
 drivers/tty/serial/8250/8250_port.c | 14 ++++++++++----
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 1f4f66321d41..c3fef712d42a 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -73,6 +73,8 @@ struct serial8250_config {
 	unsigned int	flags;
 };
 
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes);
+
 enum uart_port_type {
 	/* Internal 8250 only */
 	UART_PORT_AIROHA		= 124,
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 31d15e52a7a6..cb882a388e02 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2984,16 +2984,15 @@ static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
 	return bytes ? bytes : -EOPNOTSUPP;
 }
 
-static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes)
 {
-	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 	int i;
 
-	if (!conf_type->rxtrig_bytes[UART_FCR_R_TRIG_BITS(UART_FCR_R_TRIG_00)])
+	if (!rxtrig_bytes[UART_FCR_R_TRIG_BITS(UART_FCR_R_TRIG_00)])
 		return -EOPNOTSUPP;
 
 	for (i = 1; i < UART_FCR_R_TRIG_MAX_STATE; i++) {
-		if (bytes < conf_type->rxtrig_bytes[i])
+		if (bytes < rxtrig_bytes[i])
 			/* Use the nearest lower value */
 			return (--i) << UART_FCR_R_TRIG_SHIFT;
 	}
@@ -3001,6 +3000,13 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
 	return UART_FCR_R_TRIG_11;
 }
 
+static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+{
+	const struct serial8250_config *conf_type = &uart_config[up->port.type];
+
+	return serial8250_bytes_to_fcr(conf_type->rxtrig_bytes, bytes);
+}
+
 static int do_get_rxtrig(struct tty_port *port)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);

-- 
2.53.0


