Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE86606A324
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 17:21:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GSX/EBaI;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Zk7U2jYY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Q5dBctb7QcRLxv1pkuKXsZ7yz/ddpijW2ntncSZfwd4=; b=GSX/EBaIqOudMqMA3aqHvajUr1
	B/3xw7B80zmqZxcBJ8NdHyyZwquCc/6IPDRpJEljvQ5JSBNF9mpL1FiWg7E21R90thoVznSYxKkgq
	bTZstgEnicvJ04VJnl23de+UfHvQe21cDTOqYusLnSNnQOsX7Gorm5hIEEugy87v77b+mSvEyTP1/
	n+v0eGS1r0Q9XNAqcj5fhBYN318KcxVX5KD1Qv3eUHUxqX6MZAF9QMmwG6TFpMqjsK0KsQYSUq/ap
	Xbtr8tt/zbvsoUQGJ5YcXDtRW9LOYv8+yqR5kg4yxOmSYuefpy6Bo8P1PI0jQi2F375C/DZP7+cJm
	sEUg1x0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFvD-00000003qn5-0QtJ;
	Sun, 06 Dec 2026 17:21:11 +0000
Received: from mail-oi1-x247.google.com ([2607:f8b0:4864:20::247])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFv7-00000003qkg-3W63
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 17:21:07 +0000
Received: by mail-oi1-x247.google.com with SMTP id 5614622812f47-57eac2a0602so2564155b6e.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 09:21:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577664; x=1797182464; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q5dBctb7QcRLxv1pkuKXsZ7yz/ddpijW2ntncSZfwd4=;
        b=Zk7U2jYYQvjt6SzSRmQCyJfTblOUAebW93B/l2nA9FLSvn35bs6bC9vNdINmLSYkyb
         mBhVRhsxiSjOkYFHcTjNeWD6hhWf3xaB6SMJhgCsF61r1jmdj0sOuBYQzUAcRUM9DJAs
         Y/384ltZMpxMJXdkAm4Hl44VJxGR/GN+/HAQVFst5+oxkQKExDOSwPBA00rGGX8uqZEF
         jAVDzCFttekNgLYyKRzi5+W6Qmw8b8Ly4NBChgXAKS4/VfuLA8yso1qiirzJbbZmoURY
         9sRtf+/zVoWAnOksNwAt++0nyzyLQ9TI/G561cqmDq47NRtlkO3Gcq/zsbupXBG0o0MX
         jbhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577664; x=1797182464;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q5dBctb7QcRLxv1pkuKXsZ7yz/ddpijW2ntncSZfwd4=;
        b=Z0ovJZvYsQF+alQWFlmVgJkLEuVwIBb9jq9M8B5858fOo4c20n7LIfFhHIfROBN+Zt
         0ftjinvhSmLYX/tDZq5RK+eAY2kVizk7TSaT1QQjONuNCz3izsmLi2KxoQnNcuILvvvg
         Y+krZqqw5J+oiFm/dlwQLOv5hb1DWYMdR6J0gkctMp7mbak4cQyMxxv/gJicgLwN0KrQ
         vLAQfPP5aIN/qBhJAbOiKEVkO1ME6LNwapAsBwPS5kEnBUXY+W2oqhBxgdhBLHUksYbn
         QlwueXpAOfyq+HEtD49xsqHWg7xLI4yFHpcSMLIlJQmkCZcqSOTb1k50phP5aMG1+wTR
         o6sQ==
X-Forwarded-Encrypted: i=1; AL+hErGO4b/IafyTpQmBocVT93Wiuch1WoomcCwmhRS9QaqkFq4+HHDchZDIqq0XWJ4MiqvzYmCvt8xtKskyOZj4292X@lists.infradead.org
X-Gm-Message-State: APuU4Z9jCrbHw81GKNkfBARLkp1ggHK2tIynLmRHA9JccigL8gEykh6S
	nqRhILJ9br6XKR+U24BiSfuR2NPHI42Q8qHm30ii5JzyGXuQ5dFto4+X9TKsrFij8LJRqA8GngF
	yPnb2vKe+Fg==
X-Received: from iobp27-n1.prod.google.com ([2002:a05:6602:869b:10b0:9c7:6571:3e03])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:e85:b0:4f4:3790:65fd
 with SMTP id 5614622812f47-57f20740b9bmr6933129b6e.29.1796577664077; Sun, 06
 Dec 2026 09:21:04 -0800 (PST)
Date: Sun,  6 Dec 2026 09:20:52 -0800
In-Reply-To: <20261206172052.3906812-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261206172052.3906812-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172052.3906812-4-irogers@google.com>
Subject: [PATCH 3/3] pinctrl: bcm4908: Set .owner = THIS_MODULE in bcm4908_pinctrl_desc
From: Ian Rogers <irogers@google.com>
To: "=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?=" <rafal@milecki.pl>, Linus Walleij <linusw@kernel.org>, Sven Peter <sven@kernel.org>, 
	Janne Grunau <j@jannau.net>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Neal Gompa <neal@gompa.dev>, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_092105_883655_51044131 
X-CRM114-Status: GOOD (  10.42  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pinctrl_init_controller() copies pctldesc->owner into pctldev->owner,
and pin_request() / pin_free() in drivers/pinctrl/pinmux.c call
try_module_get(pctldev->owner) / module_put(pctldev->owner) to keep the
pin controller module pinned while consumers hold pinmux reservations.

Because bcm4908_pinctrl_desc omits .owner (and bcm4908_pinctrl_probe()
copies it verbatim before calling devm_pinctrl_register()),
pctldev->owner remains NULL and try_module_get(NULL) silently succeeds
without taking a module reference. When built as a module
(CONFIG_PINCTRL_BCM4908=m), the driver can be unloaded while consumers
are actively using its pins.

Set .owner = THIS_MODULE in bcm4908_pinctrl_desc.

Fixes: f7e322d99f11 ("pinctrl: bcm: add driver for BCM4908 pinmux")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Context:
  Following the Linux Plumbers Conference discussion [1], the __must_init
  attribute (wrapping Clang's require_explicit_initialization) has been
  queued in driver-core-next for v7.5-rc1 (commit b8a53320a885 ("Compiler
  Attributes: Add __must_init macro"), alongside its initial user on
  struct kobj_type::release). This bug was found while auditing struct
  pinctrl_desc::owner initializers across the tree in preparation for
  follow-up __must_init annotations after v7.5-rc1 lands.

  [1] https://lpc.events/event/20/contributions/2392/

 drivers/pinctrl/bcm/pinctrl-bcm4908.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/bcm/pinctrl-bcm4908.c b/drivers/pinctrl/bcm/pinctrl-bcm4908.c
index 3ccfc45f7a8d..5e822ac0621e 100644
--- a/drivers/pinctrl/bcm/pinctrl-bcm4908.c
+++ b/drivers/pinctrl/bcm/pinctrl-bcm4908.c
@@ -457,6 +457,7 @@ static const struct pinmux_ops bcm4908_pinctrl_pmxops = {
 
 static const struct pinctrl_desc bcm4908_pinctrl_desc = {
 	.name = "bcm4908-pinctrl",
+	.owner = THIS_MODULE,
 	.pctlops = &bcm4908_pinctrl_ops,
 	.pmxops = &bcm4908_pinctrl_pmxops,
 };
-- 
2.56.1.915.g69d5ec7298-goog


