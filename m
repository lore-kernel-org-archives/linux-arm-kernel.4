Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A81606A334
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 12:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xRBd1uE7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yqcTmnB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Cptf74hsCzLX7E8NJI9HFE9iCR60oTm1IPy4QUg4yr0=; b=xRBd1uE72f3PW+
	8Uz8jwEfwBooIIG0X1chpS6IhcMQqEAdyQ6mICAqXc37NeFHwdtINpmtV60cof1b87dr15cBSH+Yr
	BkEnSfm3SmV7k3T+lRdsfT2A7V7IICdSbhc6rnvp9VgzOlUJpkj9PeSb/j7V+3UVKZE45cRCstPYD
	KIf1YM8UeqAxCFNsi4xEfsVzSOASGSHyfZrZsYgxcOVh/tvcSAjvZRwXRUDxe70qC5YaN7kNHGIu7
	r2ydOfdvnfHmmshLwvtDG3xxW0Ipsf4qBysNbUAV/2venVHpiMV4nCiPDMfY7hI4vfgXYsVV9nQLN
	o7ztngg6AbkrQmFVe85w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfFwE-000000069Qt-2LuJ;
	Sun, 20 Dec 2026 12:22:54 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfFw6-000000069Mi-38F0
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 12:22:49 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4ef23c94113so544100f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 04:22:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769365; x=1798374165; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cptf74hsCzLX7E8NJI9HFE9iCR60oTm1IPy4QUg4yr0=;
        b=0yqcTmnB2JGcv7ACevjmc/242RW9AOiWJbWdBYAZvs5qFu/1V5Y1vd7hiLJijqxeAg
         n8zfHGvCQnpotHMDsTd69gXZz5eV0b3f/ObCy0SPiPkm0j2FLCNvE0zkRb/ftFFeOn+q
         ImjyZuDGIsk5l9TnCeLF7Z5VoxVrXfb+pAlWG9tPnChxPuPuHkesA2HgkDAZQ3GkiMOn
         fspBLNKLLDe+gOEuFfHUszIoHHbJpQu7RdjAiq2DioRMPUWMC9QfqcrJYTa9TdJ1sXcq
         NohSkbVnloe45XrYOHz9nuh0xYrddRSv+dBWpO39e6AnjNZ/Xw9VDkoTkNppw3+rZn1y
         U0DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769365; x=1798374165;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cptf74hsCzLX7E8NJI9HFE9iCR60oTm1IPy4QUg4yr0=;
        b=xdKR5/EVNer+gmCg683PBgcIithX9771uf+vdMa72KJFn9GPWYcMuyBqsQq1YcsWhb
         Zg1ktgvFkMjjTj4dva4znuIGsrQ/56f4OlNHL5gpuDPFCgmWGRZmGFj3mrhGR8sgJ5lP
         89d6faZz+L1N/ZizE9pZqlywK6ArEawkFjRtsUpXy0+vjAuOeaotf8WIi1jkDLV5nTkP
         JNAGLCJbpQJFB2xE79EHLG3BoUbBL/l4jThNdQPXvKw2xEpozr174v2/Mb4l2UAjBb9v
         6TtYsbCHwSJg6godMqE0xSNG64TYu/BK+kUr8DadSmgysB8PeT5tE9+65cmsrG0W6ybN
         Ylhg==
X-Forwarded-Encrypted: i=1; AL+hErGY2X7UraaZ/F9mDoVcdVDgVnAYTymW9aVQq+YNcgnLrAtsALD8ONUL5UKkUkpSYhumIddsN+7QW4mC0gNYoxhx@lists.infradead.org
X-Gm-Message-State: AB4q+uFubjCpTLu0spbLYGIHsLX/ctzGOwtB+jyVVAJJRv76Rm0QVPZ2
	v8JAo2Kb4xs7tIpSEC12WjXlANfH+YYC/9n+E8/EvJCgDv5QAf0rOUyf
X-Gm-Gg: AZFdTZe+u+3Xc65WVFuYcPj2qrjhEshVNOkPJALf+8I3bRcIy9d13VFxq2+MO5GCy4u
	Qa7d18hg67dLVb65lMlBDMbPBNd8z7nbjUs+wv5AUodRLUbIyZqW2I3hBi+aZ9YX0QiJTr3HcFs
	eku03ve6wUYxj2mi1+FyMsXXhYFqmXuM6QRyoPBwN7/nkHtm4n7qP88+sjy7xVVAxqqSwP2OgYy
	SBisqcjOe5otXI/f+DFhbhLAAVpUJ8na7tL8yNugDRR7XTU4Tvq7HlKuZL4iSj0bi2AmANYYRh7
	6fVhAf46ivI30ZEfVOqBB5Zl2GAYClVCW3gMPsz87CsHzVgtegi9GwVrvQkOnj/nbIu24QhieQx
	ddBTgzTKDxdvo7f8cXl0bSlFxqGc/gBWGpZ6MKLxDs4mWHW75Uy51hkSAtJ+sUvtNFRxkmq1V1i
	n8h4/9LigOh8MNfnAnjV27GuzEPFMKB3r5oSpo1Y7GKWq4uz+U5oUl89FzWr/EerHncNO2ioUft
	ULD9nxDpsk9zNZzpVRss+RxZyT+XsushcuEWS3C+uBZhXtl52mof307VMUITtEtT5Yluj2TbdLu
	fWJIsFa2o12C8mTyz5ZCX2ADf9wj7XPKnj1R4YftmRFyY1jfXcKxb4BAJ1XM8IuGkwTaeBO/iG0
	L+O2JEl1sYfdW1lMQvow=
X-Received: by 2002:a05:600c:692:b0:4bc:38fc:8140 with SMTP id 5b1f17b1804b1-4bdaddce8fcmr77675975e9.2.1797769364803;
        Sun, 20 Dec 2026 04:22:44 -0800 (PST)
Received: from [192.168.100.235] ([154.182.98.151])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0354sm9900479f8f.41.2026.12.20.04.22.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:22:44 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Sun, 20 Dec 2026 14:21:15 +0200
Subject: [PATCH v7 01/10] iio: adc: at91_adc: skip unpopulated triggers on
 teardown
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-at91-adc-v7-v7-1-9ef936d4e3d9@gmail.com>
References: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
In-Reply-To: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Maxime Ripard <mripard@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 stable@vger.kernel.org, Joshua Crofts <crofts@kernel.org>, 
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797769358; l=1561;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=Nb81AOL7NSJXv6lqp1t0+o2TkpGCdYcJeZI+PP4db/w=;
 b=x9qF2RTVNxDOWvmWjNGFY69cCNSgg88EsJz3yErgtCUXL4Q6yk/Km9giv6KWeFpQAQBRRUHa9
 oenrlan1dd4CqVB1m8hrIhaoQcMgqd6JpWZV32ddeNpC4PO/kTOzcbr
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_042246_804827_EFB72869 
X-CRM114-Status: GOOD (  11.84  )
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

The driver keeps an array of triggers and leaves the slots for external
triggers unpopulated (NULL) when the "atmel,adc-use-external-triggers"
property is not set. Both the error rollback path in
at91_adc_trigger_init() and at91_adc_trigger_remove() walk the whole
array and call iio_trigger_unregister() and iio_trigger_free() on every
entry, including the empty ones, which dereferences NULL.

Skip unpopulated trigger slots in both loops.

Make a minimal fix to simplify backporting. Moving over to device managed
cleanup will shortly remove this code.

Fixes: 0e589d5fb317 ("ARM: AT91: IIO: Add AT91 ADC driver.")
Cc: stable@vger.kernel.org
Reviewed-by: Joshua Crofts <crofts@kernel.org>
Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index 59d6ee25c30e..ad9b1c4796ba 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -661,6 +661,9 @@ static int at91_adc_trigger_init(struct iio_dev *idev)
 
 error_trigger:
 	for (i--; i >= 0; i--) {
+		if (!st->trig[i])
+			continue;
+
 		iio_trigger_unregister(st->trig[i]);
 		iio_trigger_free(st->trig[i]);
 	}
@@ -674,6 +677,9 @@ static void at91_adc_trigger_remove(struct iio_dev *idev)
 	int i;
 
 	for (i = 0; i < st->caps->trigger_number; i++) {
+		if (!st->trig[i])
+			continue;
+
 		iio_trigger_unregister(st->trig[i]);
 		iio_trigger_free(st->trig[i]);
 	}

-- 
2.56.1


