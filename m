Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ACA1606A6A3
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:33:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LLmH5fRc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0lf5POTG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Xc/MkBxs4r8k2BtB60kv4inNCNNnt+cKgoyfSggqakc=; b=LLmH5fRcaEzPxqsmc3vOM0+hmG
	vFgxkKsBCXdy1OyzSiBPOAVoQtBCURmYvp2LF1Pl68atfhm+oK5B2TelJR7fbk8dFnV+gFA55pTy5
	jN97lprQbLm46kAJfo6VnOSdwJsTHpSsxWKQgXBPDMEiB/REO5aG8ykOsYgfbPtf6bXYqhGoHtvV/
	r85jiYtiu773CJhnOipPqkyz/UpT7Y+Oyd3hYw+mOqU+8SFrCoPLZ2DtdFN4b9qQ5PeSa0LKLPc3T
	1rmJhYsbmGFa8t5C11GIczgbzamnf/RbVUUYZLZMtWB3+2hJ3DoecRQ/rMCkI2k/1KqkutyX7mkwm
	8zCu96kg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAgV-0000000FSja-46kt;
	Thu, 03 Dec 2026 17:33:31 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAgS-0000000FSj1-3Xn6
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 17:33:29 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso305675e9.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 09:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319206; x=1796924006; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Xc/MkBxs4r8k2BtB60kv4inNCNNnt+cKgoyfSggqakc=;
        b=0lf5POTGRO3dOygE97vmzHIRgmlAQVurGgsl/KI2dTHz3v/XL6TvkV1Fi9JsAVXAfj
         s46ynFesUVUhuOF4UiOv8l5+/xihOJrVR0zYn/gqy/mdN6fMLCf79CbyufO/dRwFUatG
         zhNneYDNkmXLpY3q0GOHocDlesp9ujUv1Qck7RJfzUSntTN0umOmdVPRzUhVLPAqIxJi
         uwo/e6+X6+9EJXgSL/79QoBY0N/Da+fjlnP2IkCzQ8FFQnCdC3AI99Zw2UuOcK+uhXsC
         /nXuB7++utk3cfIPPDhhiEKgmwQ/EP7aDnTrkkGwUjB5QjEihO8GX+H/ZZ6l1ByKAxus
         RxUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319206; x=1796924006;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Xc/MkBxs4r8k2BtB60kv4inNCNNnt+cKgoyfSggqakc=;
        b=QUokJpdd3opyqf4v3oNOb6BL8/nVhzWMBdv/LGCW8gMRLMMw/FKiXLwz8Gyczo9Oum
         bM7FLcAAI9vwJfo2ZGN9p1OxJXsAUQF8Lvdlae4RhaiWicTxTc6AxXsKVeP3vXTIof/I
         yS64r7ziJmah0ZihJM1cOioJHxsb25nYejwHweF/yRxRw+wMFe6D6d6dUnJwVrKmbjdD
         lI512hg5xRhXeDMhE9b3RUclChw7PTVy5mjPePaQw8TOVSwqFMB4UT/RkAi9Eg+mRYh1
         /lxhKud6Pyxx7kRP6ifx7nIzRFHJauNShC4VLqhcq7yNp4HgojeFI83SBe5xVpgVhfAl
         a52g==
X-Forwarded-Encrypted: i=1; AL+hErGD8JOIeja6Qik216k9skwUEJqzGflviKBzoy0HCgsmfX7qOTNN/JEUhABjrAZxx3lAmRQ3t4+ugn9czbNcY9Rj@lists.infradead.org
X-Gm-Message-State: APuU4Z+AsISkVbex7KBPvtI2UrEhVHQecf6UrVOFagtMBeSQ8HKfvpom
	UKIfZj03v/uA52NkOuCAThuiu6NGDPk8x1AbdNXKcC0Sv5vGLRljQUGa
X-Gm-Gg: AZFdTZdIgwgGA2uykI7IIr2pBljEQhg5b6X6/AVzhiANpnvQXg7I+wQlgVDdw0OSviY
	LZy0/xv4PxOG6Id8LjrqxjKobXFVbxXrJzKEpJX+UbRm50ktVPO2MccNi+9yTCZAqx22VoMwsD8
	p4d+A8/s4xU4GLxnKktkQHJ8k06oauzROwBsi9hkOYCLxpjgo4QcHLj2z80VTtIn/CPB5DaAWT+
	7/45BTUuBShwDCpxcEzEtX/1UZvmE0BhzPtNGdLhvv+dHUTsPT/ve/JEjNDvzHyl2UU4J9lAjnU
	BY0dkvJARhdfg33MLo0VkfY9bMraMwu2kaMEu8Rkidaj4Fl10J5g1eweepMHw4Mqv6BoCAySuWL
	P7VWvk2LyvXLLmtjBO20C3IhwMs3GTtfTVvRNZ8i5tt+8r7KJGEnkZkVPgXsdyzuiTeP8rWxPCw
	qk8ql0zESb1dSieXERQkRRvBsuGZ18Yz2GHdzK9O7jfNhoupsF0dLi6uhKkgvOj84kkBqjyBPZh
	4Xu6pGDyhadcTDci7lluZBtfpoqjIJbm9Bjyn2+Ja01LUfMd7I0BIHFO6nueDMkEWyI0hcTuwXU
	0HMBTajUFbZVfMityEYit7dwwCZDDgT9wi7FCnRAzuUkATfcplME
X-Received: by 2002:a05:600c:5487:b0:4bb:5de1:e92c with SMTP id 5b1f17b1804b1-4bb88813157mr872173415e9.26.1796319206458;
        Thu, 03 Dec 2026 09:33:26 -0800 (PST)
Received: from [192.168.100.235] ([154.182.95.194])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066657sm74447655e9.11.2026.12.03.09.33.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:33:25 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Subject: [PATCH v6 0/8] iio: adc: at91_adc: fix NULL trigger dereference
 and convert to devm
Date: Thu, 03 Dec 2026 19:30:04 +0200
Message-Id: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyzHQUlJIzE
 vPSU3UzU4B8JSMDIzNDQ2MD3cQSS0PdxJRk3TIz3bTk5FRTcwOLVEOzRCWgjoKi1LTMCrBp0bG
 1tQCqrnGDXQAAAA==
X-Change-ID: 20261130-at91-adc-v6-fcce5708e16a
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
 stable@vger.kernel.org, Joshua Crofts <crofts@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796319202; l=4838;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=k6tncuDVf+tu2n6hir6Tbt9/hbS6iot05eRCJgy7LJA=;
 b=3w7IaPuYqXtOD0T+haov/TvOXnDVXaFllbpdWj6oRa40r1d//6NSHj9DGJGItVD6Hkt0ay3iS
 lVp8PUjyYo1BLQyVFmPRhGWXoNqKd9Ki/D6gob9WrHpUAVlFL5H6EDw
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_093328_908270_CEA9BFFC 
X-CRM114-Status: GOOD (  16.23  )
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

This series fixes a NULL pointer dereference during trigger teardown in
at91_adc and modernizes the driver to use firmware-agnostic property
APIs and device-managed (devm) resources.

When the "atmel,adc-use-external-triggers" property is omitted from the
Device Tree, at91_adc_trigger_init() leaves external trigger slots in
st->trig as NULL. Patch 1 provides a minimal fix in at91_adc for easy
backporting to stable kernels, while the subsequent patches modernize
the driver and convert it to devm_* APIs (removing the manual teardown
code and the st->trig array altogether).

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

Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
Abdelnasser Hussein (8):
      iio: adc: at91_adc: skip unpopulated triggers on teardown
      iio: adc: at91_adc: drop duplicate IRQ allocation error message
      iio: adc: at91_adc: switch to device_get_match_data()
      iio: adc: at91_adc: convert to device_property_*() APIs
      iio: adc: at91_adc: use local struct device pointer in probe
      iio: adc: at91_adc: pass struct device to at91_ts_register()
      iio: adc: at91_adc: use HZ_PER_KHZ instead of raw 1000
      iio: adc: at91_adc: convert to device-managed resources

 drivers/iio/adc/at91_adc.c | 287 +++++++++++++++------------------------------
 1 file changed, 93 insertions(+), 194 deletions(-)
---
base-commit: 3f66b2a8051f61c2039abdcc26a4e5ed3dbc0009
change-id: 20261130-at91-adc-v6-fcce5708e16a

Best regards,
-- 
Abdelnasser Hussein <abdelnasserhussein11@gmail.com>


