Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBED1606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 15:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ght1IPCi;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=M1n+j4Sm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DONRUAyUSZQOmCjXL4nOVzVVliV9n2/8LdPxhLz8Brw=; b=ght1IPCifLUFJ8
	K/7951mMz4YbDCnd7N9loRYMNgPutEiWjZ+BT6qv6aTHmZTKrHp0iIXD9CxgPrZNhktp/mXtuszr0
	k3jC5Fecw9PNF8MK6RIzfi1D3u4DzKYpLfmFDlSQhih3wyt1gcnVcQRz1h21B8afFoWSOoi590VA4
	R8YELD7B9YP+OnihjvwZJ4AjOEuqw/u7Io4kHA+NZWS+HmfpZbrBEylEbmKOg34mpuDiBolwoQobe
	u9aB8uXT6rz81l2IjpFgmJTmVfRP4p36jv7180D86ejvmCTFp0aWRqDhVXx8327d/V7dy0uqYGPBq
	bb73zo2Eva6HNX91V1yQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUhy-0000000B32A-1PI4;
	Tue, 15 Dec 2026 15:44:54 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUha-0000000B2ly-1mRv
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 15:44:31 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c554563b826so183060366b.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 07:44:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349468; x=1797954268; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DONRUAyUSZQOmCjXL4nOVzVVliV9n2/8LdPxhLz8Brw=;
        b=M1n+j4Smhysg06sgxD8g9zT4tbL5sEiHVXpfXy0Dhdwh+gm4jH1EfBtd3mztTtvxzb
         9tGjq7rz2jwNTX8qT3rlaLdYU1LcEZW6qvupNbw41VoANWo3EUHzyrr4XYAoQ1bmH42g
         WbvjWn0XGj0zm/N+JL70ki6gILFK9zL2g30e1CZJTWrJO+ojRcFfYiGzf6+xqgGlfEx2
         4waKB3KvZyVKENBmFDVnOTF3VmGXNYuNbAovtE1TVAolw+Tf8u+BvFyQrVS8A/IUoX0t
         LFO+gMAeECbrecViCkT1AGr90ZOjKs/27pXAEebDJ23FDQF/6OEEPaQMGgFRi4zTnkfA
         YbLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349468; x=1797954268;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DONRUAyUSZQOmCjXL4nOVzVVliV9n2/8LdPxhLz8Brw=;
        b=qocKB7x3my/RsY0bSzTI1ThGId8nrh+UAclcuOOEy5yLeKTzmq8AmpWoo+yo0sUgoT
         kBHmkYcOBcTvrk6CBKbM4QmfhHrimzXHwwqnMAT5nhNWQcXP5hZiDACzwpaJ98rHXQEs
         hWHHDP12rG4QQuY71NC+2zWnBgBgo8D89+TQyeuNuwRpnK/ZFYttIJXJhDrPPYExVBeX
         UyBK8RDgasrVPVPDxOVxE7oWHkUSeuDlnBvypBV2gqqfnQPrlhAoPgzDoiqjO1KQsMFa
         TKO2f8539CGfP7p4e2g0YPoXaqDcxm7SG+Q86h0bx5qAjbDwBkK+USvzgA1NPqOJuyFN
         Nniw==
X-Forwarded-Encrypted: i=1; AL+hErGttqkw5ob1HLldZfJ8jGfKXaSEDOuXBA+qwPPzSVsblK//+FvqbW+kaXVsubyDvwwHQqu8df+qhBx74vhfdfKp@lists.infradead.org
X-Gm-Message-State: APuU4Z9Vz61SBITB6iiPPOC5w3quaeUdYstetE70CZ15dxVe/u2LC3Fe
	tj1YaLbtJ1Wlz7UhTg7BHu7q1u82yvrkdmafymTVLZciUy6qcYvLawANtPG4hBO9hXM=
X-Gm-Gg: AZFdTZcx95OZZDiF5ELawFQLRzvQo1YSFYFhQ32wjoMJmazIN+lTW7f2h7MinhHqKxt
	vn8gtApzDlBrhAmA5waYcnihhal6dWl5qih/83vcgpjaHZdC3ezuvbChmku6zvjGFYH5bvkHILn
	6vCyBTDo7v3o1WCA7F2PNwSnrNMggYZazuw5nV8QE0/yb8aMrqMMoJkAAs/VIFFiwfwC6+6PDo0
	Nsq+Yle/acRslZH2BEgL5egO6DCCJiyUNlSXtZbmYUg2p6xvAD1kRnvZWqjW25OhxGr/QZCHInR
	yMYyRFt1IjER5/lwtc6ftDgSd4X6lPjxncu95fNhnplNw31JQ8Tu1/71hiPd5heVVwwkS4k4Tu3
	l04TDESbhJKT9JDXa4Deh8TvVhs3qmJWQhj2dgcBGVxOw9dFWK47IkOHcr8AHql76ZOkUFsk7J6
	Hw0gxtrJZRKulXHkVhKXIDdHiepanZGIA5TatQnX/Lhkcj+POfSPQst/VWxSwzc7Ef2RIRhdoLb
	NAKy154QZ9wpV0Z7Mr/JEOuJDrOUaB+F346VVjs0vAOxr66MK9Uw8wtqCTEqxjGuPNkTDL8dliT
	XGngxU8eQnl+Fj7uyZtVPgDuNXNesK2RWjEoMh/2HbjUqU8xqK6IkEAYh73sHmIvx4gHdNLh5qL
	A+/P03vEuQMSdLnNDAt4MHUsd6kRBkVIogbEFlPs=
X-Received: by 2002:a17:907:7813:b0:c51:369a:4263 with SMTP id a640c23a62f3a-c564b36c68amr185150266b.10.1797349467919;
        Tue, 15 Dec 2026 07:44:27 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:27 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:15 +0000
Subject: [PATCH 05/11] mfd: sec: Add compatibles to s2mpg1x meter cells
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-s2mpg1x-odpm-v1-5-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_074430_482543_4A385D35 
X-CRM114-Status: GOOD (  12.97  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The meter cells of the S2MPG10 and S2MPG11 are created by name only.
The resulting platform devices have no firmware node, so a driver can
not find the measurement channels described in DT.

Create the cells with their compatible, so that the MFD core assigns
the matching DT child node to them.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/mfd/sec-common.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mfd/sec-common.c b/drivers/mfd/sec-common.c
index f8525645c730..303ef1884bab 100644
--- a/drivers/mfd/sec-common.c
+++ b/drivers/mfd/sec-common.c
@@ -43,7 +43,7 @@ static const struct resource s2mpg10_rtc_resources[] = {
 };
 
 static const struct mfd_cell s2mpg10_devs[] = {
-	MFD_CELL_NAME("s2mpg10-meter"),
+	MFD_CELL_OF("s2mpg10-meter", NULL, NULL, 0, 0, "samsung,s2mpg10-meter"),
 	MFD_CELL_NAME("s2mpg10-regulator"),
 	MFD_CELL_RES("s2mpg10-rtc", s2mpg10_rtc_resources),
 	MFD_CELL_OF("s2mpg10-clk", NULL, NULL, 0, 0, "samsung,s2mpg10-clk"),
@@ -51,7 +51,7 @@ static const struct mfd_cell s2mpg10_devs[] = {
 };
 
 static const struct mfd_cell s2mpg11_devs[] = {
-	MFD_CELL_NAME("s2mpg11-meter"),
+	MFD_CELL_OF("s2mpg11-meter", NULL, NULL, 0, 0, "samsung,s2mpg11-meter"),
 	MFD_CELL_NAME("s2mpg11-regulator"),
 	MFD_CELL_OF("s2mpg11-gpio", NULL, NULL, 0, 0, "samsung,s2mpg11-gpio"),
 };

-- 
2.56.1.987.g2ec0ab4260-goog


