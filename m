Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F883606A689
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CdpkYmHf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KsEGxrTo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=e10Z48WF9KtvvbzwEP/96ZpzF1ZC1E7izlS/X2LPvKI=; b=CdpkYmHffyr7iX
	Wvs47sewFh9D8xClGZhNzXmpcnvYRPqoA2G4YPLkXuaj908P8EZ8F6rxyBpEiwDhDTcrnxrnbn8ki
	0GLlAJisC8CBeW7J/oRCM+/n+br91WNovMHJPk55bBtEy5Er8TEdM/AN8SURKHABnm4mHEawBQKek
	tuQ8WMISIjKErfumNu06KivWjHWeimQS1B3rAOF0IDavZa9V+SFb39/Zf0EqF6fJ/z6Xe2USeQYm6
	D73fYM4atBMBCouqe6JDZ8Khf9fTHzlQIT3UB5upBsws9zEqret9PGK4AZIPi+IQtupoFOZSwmAWs
	fVsJGF87/HfCtmmIC27A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAga-0000000FSlU-0g0g;
	Thu, 03 Dec 2026 17:33:37 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAgU-0000000FSjG-2v6o
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 17:33:33 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-48e09aa5264so68120f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 09:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319209; x=1796924009; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e10Z48WF9KtvvbzwEP/96ZpzF1ZC1E7izlS/X2LPvKI=;
        b=KsEGxrToefMscBrdFx2qusA8OSFfUUFKLQZhxAbG/+6SelbxfJ3zd0nvfv1j6QLnSd
         gqiknjPyMyv0i5v4VERB1/D8vgUmXDuDZueWsFl5ml4sE0ZavqorCnxwJ4iPLi8hOUeV
         Gx0ZHIAhyJdVLC9EWMAG9TtJMm0J9NAKjitzuDYDGjSsGY9JoI8XjBAhuNqpKTw0/pIL
         dIqIn0rSFPyB2ktgrrN8K1KV3aeygtvI3twBGHFHXogatgcfFXj4sAikIcQ7mIrewPG/
         YRyZFuIsP69BRUu/rYS5fKGAyUVa9YOs1UneBUXZfA8cBJXDqPmBYYybXRXviZuSRiOX
         bA+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319209; x=1796924009;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e10Z48WF9KtvvbzwEP/96ZpzF1ZC1E7izlS/X2LPvKI=;
        b=HRg7XPoyu5LPrpZq3XIgtd9Mg+EoWPfMgNwPC0aBoL+kMqWoOgZoS6Vm4T2uBQrX33
         vaUlkKUPHP7sZGCCiE7icbZ9z9ngomYKmHKPxL3W9aeBe5whLOHioD6zgUYb1I2Dmu7V
         9XeGwxom6JUoxI3cHqIQv7LC/qTocVH3yzFSk753I0IOy/Fns+bNrzyZQGEkoj94Zj97
         SRljrNSbO3R04bc9ykPJADETAloiz5pIqRPKvVRHh31o7ve3OUgF/T6s8EYXUV1FVC8H
         aXeCeR0mRNOpUYtCkbXVZ5gk2QJlbr3lTBuw5mPO4FUjRwSIp2A6UNQDnSbHIaOW9zZU
         CUUg==
X-Forwarded-Encrypted: i=1; AL+hErFnua3SojXOo3SixZqjdOF/WEJnvfYiNGDT1HLb0Lwq+KWUlrBlDgfX5/DNPVOLldzlfzi2q5oMpog7JtynV4hr@lists.infradead.org
X-Gm-Message-State: APuU4Z+FkDt5f7Oi0psLwQKiXHHImfVEGz6bcc10J6shlhqFEgov8hKX
	I055u5h7tWF5wVAHBsFtshw+0ko2hu3OnjM7x/VyYCFpjK9tsCZ0s5BA
X-Gm-Gg: AZFdTZcoPahTN7H8cz2Bsb5Sm5kyc7NWdqlVUdng+uoYppfG7KtMmkxnkFZmVEOK3By
	JKKXP8OUXfLvL7Qn3Ihg6mhT1gHXuFUUnbCS/+qnBI1yVQ3WOd5JwBdg3DasWgWqhvkIw6OI9EB
	4quI12KhaEgBV9taCzrn8PAxtyHa64X+EcIA+nvKaKiltMw6b5NpDtOlnPI5zBIy13zRGzILknh
	fIY+hKGi6hFoP5xkmZheqCpm4ex6ZaGz9ft9vbY/7lYXNFZPNe+9WzdvVMehcjK8LcM/vxoSA/b
	VfZVi0ZdgAwgTxgKrdngf0bshQSksn9f/0fhNcmKok1+L4yGro4nFMQyptSl4B298LW7+iAfZRX
	d3FrySQm5XfG4erqvigAA0/RW9FzPGfixf0j/w8j6WqYL2vdy91pyz0AFUyiXyLJGdaeNW4RMZU
	B7xmmWC901lMgRAwiynP/lGW78UHNgZPdieQOLVBXihkf0QdtH/kCRe4eHstr9M1TX4AOvMXwLE
	NfUwW2SzvTUOeF5/n0PmiF78AsW6iTd6MUy3D+mGAjhi3OVfPOj3h5bE3XyykjWv8u01PktE/5f
	GwZbiw2dUUcXz+RJUWH0ryBoPsOrS3ljurnd87GZFZLeC5n4bX3R8QArqqOtNCvPdZJwTgNL8w=
	=
X-Received: by 2002:a05:600c:3b91:b0:4bb:7e4e:de53 with SMTP id 5b1f17b1804b1-4bb8881059bmr1041516295e9.12.1796319208829;
        Thu, 03 Dec 2026 09:33:28 -0800 (PST)
Received: from [192.168.100.235] ([154.182.95.194])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066657sm74447655e9.11.2026.12.03.09.33.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:33:28 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Thu, 03 Dec 2026 19:30:05 +0200
Subject: [PATCH v6 1/8] iio: adc: at91_adc: skip unpopulated triggers on
 teardown
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-at91-adc-v6-v6-1-bfa754299f54@gmail.com>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
In-Reply-To: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Maxime Ripard <mripard@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 u.kleine-koenig@baylibre.com
Cc: linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796319202; l=1574;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=BS0VtuiFpj1Uwdgp+X3wlICtTcH2yRDZh9XZislx2/w=;
 b=bfnvOOlfluHW7A05d0sU1MKI+oMaa7K/2LxTaaSCyEcTo3U0a7hr3pqOA985lWzytfAMt/rEM
 QOosYT9mSZcAuFF+qgL236++2trk4LphzJYhW/BoHCHyGXTP5BSiAR7
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_093331_509061_1AB11EB4 
X-CRM114-Status: GOOD (  12.29  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

at91_adc_trigger_init() and at91_adc_trigger_remove() iterate over all
st->trig entries.  External trigger slots remain NULL when
"atmel,adc-use-external-triggers" is absent, so skip them in both
teardown loops.

Keep this as a minimal stable-backportable fix; the devm conversion later
in the series removes this teardown code.

Fixes: 0e589d5fb317 ("ARM: AT91: IIO: Add AT91 ADC driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index 0ac74ad92fca..a4b1d08e8081 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -660,6 +660,13 @@ static int at91_adc_trigger_init(struct iio_dev *idev)
 
 error_trigger:
 	for (i--; i >= 0; i--) {
+		/*
+		 * iio_trigger_unregister() is intentionally not NULL-aware so
+		 * unregistering an unallocated trigger fails loudly.
+		 */
+		if (!st->trig[i])
+			continue;
+
 		iio_trigger_unregister(st->trig[i]);
 		iio_trigger_free(st->trig[i]);
 	}
@@ -673,6 +680,13 @@ static void at91_adc_trigger_remove(struct iio_dev *idev)
 	int i;
 
 	for (i = 0; i < st->caps->trigger_number; i++) {
+		/*
+		 * iio_trigger_unregister() is intentionally not NULL-aware so
+		 * unregistering an unallocated trigger fails loudly.
+		 */
+		if (!st->trig[i])
+			continue;
+
 		iio_trigger_unregister(st->trig[i]);
 		iio_trigger_free(st->trig[i]);
 	}

-- 
2.56.0


