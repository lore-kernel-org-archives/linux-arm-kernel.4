Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B42B606A683
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 01:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iaA6M8rM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GQ1CKLk2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gxEWDRadV+qGpFzHaLIdpgYY8zv4sQCi7oA4nAA8fNc=; b=iaA6M8rMbqF24g
	bFMfZQSjOwPdQQaHlzKGl9VL+9qoclz+7hk+G5KajA0x8AckiWWPirQLd8A+EcDadI8S1DX9o3L9q
	7qUvgIyQHAjE4WZAFCXtVL0VU4ClC4yJHCzbdT4dYemFVxCuAcQ3cWrivH2jpql3W7Bt356ZCCAIy
	XS1zXn8vWtCcG2Vv5mAkW0iTeudnrcnEwX0JjnHhBgrCQojDViWKZLCFanvtnlrNsaEvmpaPPIxlv
	Rq6944/qcOyfyVtCTTwurCtwRrFfQZtv1dAVHYTytgaP4j94BLzl6ld3eLKLqR0lIlvyOMiVD17HC
	14gDEQ+Z+xWiPLGFwGJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiLbT-00000003EBe-0zBs;
	Tue, 29 Dec 2026 01:02:15 +0000
Received: from mail-oo1-xc35.google.com ([2607:f8b0:4864:20::c35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiLb2-00000003Dnp-2aKG
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 01:01:50 +0000
Received: by mail-oo1-xc35.google.com with SMTP id 006d021491bc7-71d6627acb3so3405711eaf.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 17:01:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506108; x=1799110908; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gxEWDRadV+qGpFzHaLIdpgYY8zv4sQCi7oA4nAA8fNc=;
        b=GQ1CKLk2F1ssF56hQLPuIvZngQD0trpBaNln2Zf4BlDVr4VzA6IIKbgT/3xct0SvQ1
         z350/Fj1z3bmkkCf+1251P5jYmxnQywVvMsplUBfUVJtzWWOeQnzDNzMxF+4jbXu5+gR
         EKwhV9JyGdd4pfotztaeKC07QCHBmAza34+S+UVP8JPbGpLywpmTVcfg7eDsYEXG33kG
         H9DsCQP1HfcYm2ykDyVWl5W5o5QJLlCZhK6IOmzC5TjGeC3ltyMWkenBTfGe9T+wiIL6
         ER27j+IPwA5Ra7BaMjFF8s0C27RTD6EmptOBhhc4HUjG0pMbM46OfW/X/rDPRZd0OgJJ
         7hvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506108; x=1799110908;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gxEWDRadV+qGpFzHaLIdpgYY8zv4sQCi7oA4nAA8fNc=;
        b=XKxi/opMzLzFoVk/XdgjWXweqkP8xauyU+d6G/cOlNYQlZ88eTvtKYVSGr/ce153ZE
         UAWL9sbqfS8i2BidclMrNyPqMpe0WybTNXgcn8DTdI8Wbi+A1LMeQV09HWtHMJTAv17R
         c5SmUaPYTrz50QQhy4DsuA8EOdXuJ1vadIA57OVWu7pLAM5Du8vEXLQDrsGp792eFbCz
         JmidrcDcrig+n1PHIVcvHaza0Gi6pWriocamc2lKPzba27nYo2LWDpcCY5S+SoJD3igP
         tJ4o+UCRtfF1fYiYWsILwhOE0ySrFrAZff9JEZGWVDG2iF1vDHACMhUyGAEZFGSVj+J1
         /8Lw==
X-Forwarded-Encrypted: i=1; AL+hErFbBKO0v3cHTZMLnKgUarL6RGwJtzMiTSlRA5CcGGxhpGEFLYQK6YdbxQcAqjeQ1U27ptXCuEb+KdZX8hR4gWOi@lists.infradead.org
X-Gm-Message-State: AB4q+uEPKSgvmTmZHh/pQ88Ry1r465Z/sr67q+ntLmvJqLHa9yaMqnJM
	8FhAtpxz/N3a2lZrznux1PGyw51CFH0W++EfVvcQrqoY7XpgLjWlO7Bs
X-Gm-Gg: AZFdTZfGkOGJd3dCeloJ/QhNrd/h95jxZKLgRKlv5syh8MRenSBSHhyTHGf5f4L6xu/
	VPYnxcM0GEYArO8u5lMthv038AK5fAFsX/zRegZGWdrRFxuPVG2lZDe71eZTlDWjDIA5yqG8eZ9
	OOmWtPuA6h4c2iEJNipC4f0m5M2J1elX6zmSgK/4w+oSshdp6y21W2n45an9dKGTav6r5PVthIv
	v5NI4SlCxCPSfc9OG+huIRgWVSUaUU7aP8VpNMBT3SAHhUDoHSxEhTS+cDn5oXIZi4jCbkiy8MM
	X0Xi82A/r3Xkvm0Rn9HvqMFoNaBanKimFlZjArHYCEvtri8ji6E3Wd6Brx1pxmxK5cjyrJL2Yw9
	jEVo0W52QghsgjOF4vR/281WFWn6AyvBXAPJCWG4xswRd9nhxCEQ9CahveSmGzjh86D0uYVhvee
	OFffN64FoFreW6vrv+ZDiUr34kjH3lWYzN1LmzAmuzGm2NU284hC9h5WVWXvtFRoQ3JKt6puz7k
	nnm2Y3ipGWavYV6CrpKJ0iC6QPcoN4wu79WKzTWtVYh9i3YslY7R9gydaOSvNeRGzyH9QREx9UT
	48YHiDwkRIqO3Wz5UTZNNkjKFY1Q03YoGsj1uafMS/cJ2KGMsQ4hri3R8ghxBCoQkb319UVYqD4
	rm8cjl0QfmXsugQaSzICunfTq0NhPDbdh/mIndgzu44yA/eQDCYvJjNaeyOo72pEZ8uJ8wv5Bhz
	QhS+z8r+A7G4yCWVgskpf3Y+ZLMHZInHAPES8DTMkpceDI18LC7o6yKAfbSvc0bTO6vNSRxGE5R
	0m65w==
X-Received: by 2002:a05:6820:c746:b0:734:6432:7828 with SMTP id 006d021491bc7-73ac400296fmr14736586eaf.31.1798506107898;
        Mon, 28 Dec 2026 17:01:47 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:18 -0700
Subject: [PATCH v6 11/25] i2c: cadence: Reject input clocks beyond the
 maximum SCL divisor
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-11-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_170148_665092_3AE57E81 
X-CRM114-Status: GOOD (  13.63  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With a 56.4 MHz input clock and a 10 kHz SCL target, the controller
can run the bus at 2.56 MHz. The largest divisor would require an
input clock of at most 56.32 MHz to keep SCL at or below 10 kHz.

The range check rounds the required divider product down to 256,
but the search rounds up and finds no valid pair. It then returns
success with both divider fields set to zero, selecting the fastest
bus speed.

Compare the input clock directly against the limits before searching
for dividers. Reject a zero target before dividing by it as well.

Fixes: df8eb5691c48 ("i2c: Add driver for Cadence I2C controller")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
---
 drivers/i2c/busses/i2c-cadence.c | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index 0c6887da47d1..336e25ad2fed 100644
--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -1254,18 +1254,13 @@ static const struct i2c_algorithm cdns_i2c_algo = {
 static int cdns_i2c_calc_divs(unsigned long *f, unsigned long input_clk,
 		unsigned int *a, unsigned int *b)
 {
-	unsigned long fscl = *f, best_fscl = *f, actual_fscl, temp;
+	unsigned long fscl = *f, best_fscl = *f, actual_fscl;
 	unsigned int div_a, div_b, calc_div_a = 0, calc_div_b = 0;
 	unsigned int last_error, current_error;
 
-	/* calculate (divisor_a+1) x (divisor_b+1) */
-	temp = input_clk / (22 * fscl);
-
-	/*
-	 * If the calculated value is negative or 0, the fscl input is out of
-	 * range. Return error.
-	 */
-	if (!temp || (temp > (CDNS_I2C_DIVA_MAX * CDNS_I2C_DIVB_MAX)))
+	/* Check the input clock range before rounding the divisor. */
+	if (!fscl || input_clk < 22 * fscl ||
+	    input_clk > 22 * fscl * CDNS_I2C_DIVA_MAX * CDNS_I2C_DIVB_MAX)
 		return -EINVAL;
 
 	last_error = -1;

-- 
2.53.0


