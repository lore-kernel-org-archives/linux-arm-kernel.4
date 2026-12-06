Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B10606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 17:21:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4yJ9GE2x;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JvvHCxyO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QDbJnPdDVAfXL6yXGoeJhdnPTFsNMDbg6XymwZs7vMI=; b=4yJ9GE2xpJaiUTQXrxeOlSm8fK
	SA9ptvvs7I1UzbJChtB6P9ZgKgIxrSHoCLuurmc3quU/meN77oDey2rKpo/HOX8cR3CLY/dFBrlZd
	csX/FAo5uCcV9ZPziB+wNj1ku4au1wBIH2w0MXcM957YmwjeRvp/kF9R8TPk0Zu9KGiVEUq0BPavV
	VWKGxqh5GZ4BkLY+LggUVO+mstCxjAN/C1/RrcN9cVQTUkjiZrEUCZuU32XmTiTJyyRDXoe8Ue1SM
	n4WCz5vstU847BnlKTPNKFf10hnmrSJYL0NZsFmTIBP6UBX4x+G9GUqkGebiWRCrrofyN7QK4kslU
	JtQQ23Sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFv7-00000003qlE-3p3d;
	Sun, 06 Dec 2026 17:21:05 +0000
Received: from mail-dy1-x1346.google.com ([2607:f8b0:4864:20::1346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFv2-00000003qj9-09ul
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 17:21:04 +0000
Received: by mail-dy1-x1346.google.com with SMTP id 5a478bee46e88-387504b29bfso8013543eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 09:20:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577658; x=1797182458; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QDbJnPdDVAfXL6yXGoeJhdnPTFsNMDbg6XymwZs7vMI=;
        b=JvvHCxyOmGmr84lfJ1kO2DhCEXJq5bn3kAa82DLexXVQdpLwq2sshR0LJyUXn1H4Uz
         8B8DRHtsW+b6r3Z3ANBKv7ptg3WPOMCLE5k9KE9dAE5ZZYGBNv8WTyiQ4dMnz939C7C8
         MRi+Xk+T2xwOc2HhHR2c4b9LTByRDE4oeMyRlQcaKO9UwMkQ1hUDC7vfVS+25Jj8AsCu
         u6KSGQGUZLuzv1r4bdwVvWKvs6IxtPFCTU9gtZ0YreeckFtxFCQj9UuBcdsxmYNmCYW8
         AWF/Yh28pnCkbvzefKjxlD+DoLDy8JTJvVJ0YwF/Nqs0vcXhH8R6VyasKDJfkBnpHc/0
         NKdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577658; x=1797182458;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QDbJnPdDVAfXL6yXGoeJhdnPTFsNMDbg6XymwZs7vMI=;
        b=y+JTiJdqbBeYTe0wiadOpyr/psz18fRPAGy3aeCDbC5pfnJcCYTz/WJrySQdHW4XwG
         G2YuW63sPp0p+/LI+FW7SuCcFG/ciVRhqla9q+vcVSff4mSBoB49Dejot0MX/Wjc60MD
         gq6z//z9TGXTHdAEA0mBkg+ZkwFwHwu3DqSGfp+5GhYtIahWcsPZ6s4wv7YjhQIqrFEb
         ND1IrC0ve79YqWCpU1CTfJMtD3iFlIDcPhgvxliJ0R1AKF4xuwGfjdLX1+B7S6RLBc54
         iG6Ve200N/WuyOjW2IIrkrn9XhZNSoG1fRobZ7cmLVlYmU/C6kyRiPjS+BqiwEYNEDLl
         rpwg==
X-Forwarded-Encrypted: i=1; AL+hErGFuySb/4W6QkI8V+v6LterYpSyvLlGIL18RN0xSfarxVNBQ/soN7C/pgDNNKVkmRZZS2j2naOph2n2eLuwF03a@lists.infradead.org
X-Gm-Message-State: AB4q+uFMUmq4hRw9cjIlwk8RousCohVVD6nSTj3uOYULVX60vq6TCf5L
	wRvBrgZF2TIoUNZvRoaR21iuqgEgWR0LC6DNrsqeNYCKhAHYtKVJKMRE1dy2do9GnmgDBN7EeV8
	KAM5gxneJFQ==
X-Received: from dybfc6.prod.google.com ([2002:a05:7300:3e86:b0:387:4aa3:f8f4])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:8311:b0:36a:1709:458
 with SMTP id 5a478bee46e88-387521653b8mr7971337eec.27.1796577657829; Sun, 06
 Dec 2026 09:20:57 -0800 (PST)
Date: Sun,  6 Dec 2026 09:20:50 -0800
In-Reply-To: <20261206172052.3906812-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261206172052.3906812-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172052.3906812-2-irogers@google.com>
Subject: [PATCH 1/3] pinctrl: apple: Set pinctrl_desc.owner = THIS_MODULE
From: Ian Rogers <irogers@google.com>
To: "=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?=" <rafal@milecki.pl>, Linus Walleij <linusw@kernel.org>, Sven Peter <sven@kernel.org>, 
	Janne Grunau <j@jannau.net>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Neal Gompa <neal@gompa.dev>, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_092100_079738_C9AEE993 
X-CRM114-Status: GOOD (  10.20  )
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

Because apple_gpio_pinctrl_probe() omits initializing
pctl->pinctrl_desc.owner, pctldev->owner remains NULL and
try_module_get(NULL) silently succeeds without taking a module
reference. When built as a module (CONFIG_PINCTRL_APPLE_GPIO=m), the
driver can be unloaded while consumers are actively using its pins.

Set pctl->pinctrl_desc.owner = THIS_MODULE.

Fixes: a0f160ffcb83 ("pinctrl: add pinctrl/GPIO driver for Apple SoCs")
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

 drivers/pinctrl/pinctrl-apple-gpio.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/pinctrl-apple-gpio.c b/drivers/pinctrl/pinctrl-apple-gpio.c
index f903d29e8344..a2663d8b05bd 100644
--- a/drivers/pinctrl/pinctrl-apple-gpio.c
+++ b/drivers/pinctrl/pinctrl-apple-gpio.c
@@ -496,6 +496,7 @@ static int apple_gpio_pinctrl_probe(struct platform_device *pdev)
 	}
 
 	pctl->pinctrl_desc.name = dev_name(pctl->dev);
+	pctl->pinctrl_desc.owner = THIS_MODULE;
 	pctl->pinctrl_desc.pins = pins;
 	pctl->pinctrl_desc.npins = npins;
 	pctl->pinctrl_desc.pctlops = &apple_gpio_pinctrl_ops;
-- 
2.56.1.915.g69d5ec7298-goog


