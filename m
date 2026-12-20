Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81403606A335
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 12:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ErLW+W37;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nYzZThlM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CXF/ia+OA6Ia52O1Ll9WctuZSnUb0CPEaiJkT28/0lo=; b=ErLW+W375cwnKfEsHNlVp80HGH
	m4oSXzRcbflA1g89AsBw7rCp6SB78uYIxxIuVjnWYWAZobw8h28Z12hLTiLNkHc+MdH++pptbm+HN
	RcGjoOA8wXTTW1v+bdSjYP0r4JMcLnpJXwOIeIFNzaCa8NZDpxU1HGap3Elo1eoih1enknRiR6njc
	cwKquXbnpnU+oo086AmVP6Rpnq7RV8hWEW71cVFn7Ztw9kaw0DMcvco7EG+DY2pKPRsNyCCsznxF/
	KtLLZLOLeH6cFMCkerozaX3fkg1Cv6XivTWmdXDigI2gWc7GJ0HV1twQtFSfaSr7sp9Grv+t+5Rkp
	96cnhCdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfFw6-000000069My-1io3;
	Sun, 20 Dec 2026 12:22:46 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfFw3-000000069Lc-46QM
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 12:22:45 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so1365747f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 04:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769362; x=1798374162; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CXF/ia+OA6Ia52O1Ll9WctuZSnUb0CPEaiJkT28/0lo=;
        b=nYzZThlMTpqHAo4LQPKhhwkG8GjEIkDlepPN2RMR8dj8bJ+qw3Bdgi7vqnFvIGrwTy
         p/ZD6XWvxirYGERMHupQKmXPIE5IJVCkec/UYEZmVqg0hYS0PlGWauVNCy47YL4rFq2P
         1Elh52NQcj36T8vA4f33XmBJI5HbkUVFJaXOB1RaMb4LBmrFiKjBKTbVunOtvC+eSY8l
         QIVfeLkXkQsJv+x7Av9Tzq2/PUkgFag0oECfJdqA6eA+2dLWeRoFZSTZYVdneAntqHBf
         6j9AnTj1g6Q9ePz+d+xfoB+sKf4/bnAvZOfWQYYyEIdjJ6pQuQlu2q2d00GptfApN5BS
         fRwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769362; x=1798374162;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CXF/ia+OA6Ia52O1Ll9WctuZSnUb0CPEaiJkT28/0lo=;
        b=eJ0RbbEcsN7x8SngKYNmDVJjhre3XUjIeC3diBDkO2s0cAbhETCPgeLL8eHPlsFnb6
         uXxhDYtcJgF+cZZdTnFVfAHDLYkqB/G0cvMtpJKdxiT9QExgAPGkr63Hdb56eA/Jm/SM
         NdjEIa9qmvoTgkfq5BgFbKdik40p+RJPVhLywogmYZdBj5z5EpuZSwPDbBXfHfCrhGU1
         jWFcWeIfrTIFZSNTdFsSMUH9fj8JzpjeHDGXOv9EcmPQcuNxTqSIDkLEqx/6gyclaa3J
         PLHEtGr0IDcy8TgULRHlsLT6v+wTI3L5h9+f+GFG5IJfqSKBHDvSoR/k5M6YdUdKjrOh
         l44g==
X-Forwarded-Encrypted: i=1; AL+hErGxyjJzmJQcXq9XEYcHkO5BfgFmKnTsFu32FWIX1M4/Isx2qQX9F3yss2Ql0HQgYAaLPCdMU5YVoGiQBEEX7mvZ@lists.infradead.org
X-Gm-Message-State: AB4q+uEZhqJpQq4evwYSzRdTT6VHM2hifliTfd/UGhuyNSy/k1ckN92n
	1x3FXswansl/P8J9h01HgRgCEs/2FBUUujYQarY9OdtZh3Vim8zSgwBb
X-Gm-Gg: AZFdTZfqRZi4+mFpKTVhP9LzOhFDGWtRi8yP5af8bLf8Hl9ij12RPAy0fLmCa4Ol2nG
	4qRGiq+TqtIXs5+ER6VG/utwwlwphZogc37WkdZ9E4Wjwr3ORPt7lM8dj61hDn5F7aw0S6tknk6
	wHcOT01AqfiQlTpAudK55tB9mHkrZp6Vx+9GFs16tgUdWWQbIXwz80GkoQsfAtFVe/gOhRVLt3V
	Cp6z1W+/kN9HhOFpcg9+syShNlv8glZvz3GT5taH1I6ogyR8DNsqORnfo+jABbQXgs2zesta8x4
	7QlOvOBp1pQtHcAKEYmHTWvqyIqQxxUbfzrw6xj+03qrjPB+fb+IG/PvXl9HvrKKCoyhHwFj6LT
	Ia3CSNzVxRDSMneqN+MaRmg5L912olRXiapZrgaOlEx/U8esY0dDpsZoOHwboVtoLZWVOL5+ALu
	TNWQAq3/f0Sxm/bBmQvLJB7n3+iHIy0lAdhFwKt0bmp3rKMBaqy9ys/bD2Sq/+e+aLGSvrAb26C
	HoR4xl9Mw0H+6Z503YVtiPUVhYjT4RhXIA5QLBPrSyuEf+HU5vATxV2S4fnyZe351Bx1aM+giAG
	1rtjDFji1y4OUqCK0IvLF1hD22selfzt2X+Jvf5rBPo7eK3OkuNF8eW2jKxu3k8kQ6oNk3KK
X-Received: by 2002:a05:6000:29d6:b0:4ef:e29:396a with SMTP id ffacd0b85a97d-4ef0e293c49mr4329982f8f.0.1797769361674;
        Sun, 20 Dec 2026 04:22:41 -0800 (PST)
Received: from [192.168.100.235] ([154.182.98.151])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0354sm9900479f8f.41.2026.12.20.04.22.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:22:41 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Subject: [PATCH v7 00/10] iio: adc: at91_adc: cleanups and device-managed
 resources
Date: Sun, 20 Dec 2026 14:21:14 +0200
Message-Id: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQ6CMBBA0auQWTuxNEqtVyEuhjLIJFrNtJImh
 LtbWL7F/yskVuEE92YF5UWSfGKFOzUQZopPRhmrwRrbtdZ4pOxbpDHg4vBmvKPr5C4dMdTiqzx
 JOW79o3qgxDgoxTDvj5fEX8HIJZ/flDIrbNsf4ld5sYEAAAA=
X-Change-ID: 20261209-at91-adc-v7-8097a5f746ae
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
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797769358; l=6104;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=2EE/227Yem/mJgsqqIjqoOJ0IROPn2vCxp4n/jw8ABM=;
 b=I0eAw+a0FCZAFotaYkGg4lbQb03RC2zWZLoc/MLvfMCtXOY568l1KF+CWxCHvCzdLs889QbTI
 lvWPqIKTXbqDqMa5y66DPmQrQxIO8S352aEde4H/J+rZRqpZNUmL9Jh
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_042244_056541_2535B666 
X-CRM114-Status: GOOD (  19.58  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes a NULL pointer dereference when unregistering
unpopulated triggers and continues with a set of cleanups that move the
driver to firmware-agnostic property APIs and device-managed resources.

Patch 1 skips the unpopulated trigger slots on teardown and is intended
for stable.  Patch 2 documents the iio_trigger_unregister() contract
that the fix relies on; it is not tagged for stable so that patch 1
remains independently backportable.  The remaining patches convert the
driver to device_get_match_data() and device_property_*(), pass a struct
device to at91_ts_register(), use HZ_PER_KHZ, and finally switch to
device-managed resources so that every resource is released
automatically on probe failure and driver detach.

Changes in v7:
- Patch 1: drop the inline comments that explained the NULL check so
  that the stable fix stays minimal, and restore Joshua Crofts's
  Reviewed-by tag.
- Patch 2: new documentation patch for iio_trigger_unregister(), which
  is intentionally not NULL-aware.
- Patch 4: explain in the commit message why the switch to
  device_get_match_data() is needed.
- Patch 5: convert only the boolean and u32 properties, and explain the
  migration to firmware-agnostic device property APIs.
- Patch 6: split the atmel,adc-use-res conversion into its own patch and
  use device_property_match_string().
- Patch 7: explain why the diagnostics use dev instead of &idev->dev,
  reshape the devm_request_irq() calls, keep the dev_err_probe() call on
  one line.
- Patches 8 and 9: add Andy Shevchenko's Reviewed-by tags.
- Patch 10: drop the now unused trigger and buffer helpers and the
  trigger array, so that the commit also builds without warnings.

Changes in v6:
- Patch 1: Add a comment explaining that iio_trigger_unregister() is
  intentionally not NULL-aware (Andy Shevchenko, Jonathan Cameron).
- Patch 2: Add Joshua's Reviewed-by tag.
- Patch 3: Return -ENODATA instead of -ENODEV when no matching device
  data is found.
- Patch 4: Introduce local struct device *dev and const char *propname,
  read properties through device_property_read_bool() and
  device_property_read_u32(), return the real property-read error with
  "Missing %s property", and use device_property_match_string() for the
  lowres check (review feedback from Andy Shevchenko and Jonathan
  Cameron). Drop <linux/of.h> without adding
  <linux/mod_devicetable.h> (<linux/platform_device.h> already provides
  struct of_device_id) (feedback from Uwe Kleine-König and Joshua
  Crofts).
- Patch 5: Only convert the remaining device pointer uses in
  at91_adc_probe() now that dev is introduced by patch 4, and update the
  commit message accordingly.
- Patch 6: Add Andy's Suggested-by tag and Joshua's Reviewed-by tag.
- Patch 7: Add Joshua's Reviewed-by tag.
- Patch 8: Shorten the commit message as requested by Jonathan Cameron.

Changes in v5:
- Patch 1: Keep the minimal NULL check in at91_adc instead of modifying
  iio_trigger_unregister(), and explicitly note in the commit message
  that it is a minimal fix for backporting before devm removal (as
  requested by Jonathan Cameron).
- Patch 2: Drop the redundant dev_err_probe() message after
  devm_request_irq() in a separate patch.
- Patch 3: Switch from of_device_get_match_data() to
  device_get_match_data() and check for NULL in a separate patch.
- Patch 4: Convert of_property_*() calls in at91_adc_probe() and
  at91_adc_probe_dt_ts() (renamed to at91_adc_probe_ts()) to
  device_property_*() APIs, removing the local device_node pointer and
  dropping "in the DT" from missing-property logs.  Since no OF APIs
  remain, replace <linux/of.h> with <linux/mod_devicetable.h>.
- Patch 5: Introduce local struct device *dev in at91_adc_probe() and
  switch devm_iio_device_alloc() to sizeof(*st).
- Patch 6: Pass struct device *dev instead of struct platform_device *pdev
  to at91_ts_register() in a separate patch.
- Patch 7: Replace raw 1000 with HZ_PER_KHZ from <linux/units.h>.
- Patch 8: Convert the remaining buffer, trigger, touchscreen input, and
  IIO device registrations to devm_* APIs, use unsigned int for the
  trigger loop index, drop the now-unused st->trig array, drop the
  redundant input->dev.parent assignment, and remove at91_adc_remove().

Changes in v4:
- Split the series into 3 atomic patches: (1) standalone NULL trigger
  teardown fix for stable backporting, (2) local struct device pointer
  cleanup, and (3) full devm_* conversion.

Changes in v3:
- Address review feedback from Andy Shevchenko on v2 (drop redundant
  -ENOMEM log, use local struct device pointer, scope loop index to the
  for-loop, and convert error paths to dev_err_probe()).

Changes in v2:
- Drop the simple NULL check approach from v1 and refactor the driver to
  use device-managed (devm_*) APIs as suggested by Jonathan Cameron,
  removing manual cleanup functions and at91_adc_remove(), and inlining
  trigger initialization into at91_adc_probe().

---
Abdelnasser Hussein (10):
      iio: adc: at91_adc: skip unpopulated triggers on teardown
      iio: trigger: document that iio_trigger_unregister() is not NULL-aware
      iio: adc: at91_adc: drop duplicate IRQ allocation error message
      iio: adc: at91_adc: switch to device_get_match_data()
      iio: adc: at91_adc: convert to device_property_*() APIs
      iio: adc: at91_adc: use device_property_match_string() for resolution
      iio: adc: at91_adc: use local struct device pointer in probe
      iio: adc: at91_adc: pass struct device to at91_ts_register()
      iio: adc: at91_adc: use HZ_PER_KHZ instead of raw 1000
      iio: adc: at91_adc: convert to device-managed resources

 drivers/iio/adc/at91_adc.c  | 295 +++++++++++++++-----------------------------
 include/linux/iio/trigger.h |   3 +
 2 files changed, 101 insertions(+), 197 deletions(-)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261209-at91-adc-v7-8097a5f746ae

Best regards,
-- 
Abdelnasser Hussein <abdelnasserhussein11@gmail.com>


