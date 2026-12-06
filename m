Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CF0606A324
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 17:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G2NKkjFZ;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QXaTWVDN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=bkYfiXMPQbDHHADo6ZYwA0x3Qwnthua9oh9ZMTNSkqI=; b=G2NKkjFZ2GQFkkVblElnRE4KJq
	kHYVCppQhz3q3KQSEHBGxyWr6wH34uwSCGHkcojW2nCi1ydaM+r4TcBQrnNfW6yyBcfH0YfjErBKi
	8AphKUZODnggUbtCJrXV3BqQ2chB4ebOOP9WNxFdXqtEegFglSwK80IIiTywAil12TytsOt8Y2QLP
	9cxvjlmTjr2CP91HLNVAzUzqa/3W5WKGZSJdJsM/lywmMXNj1l0THVQqFuW4eFHb67cxh6vUptEK8
	5IbPanuTOA5R+eimJ2Xw6PR+y3qCUDlBH88t7/VC5S4DSwwV1XM+dyXC69aeIMj5Hjk3kg1lw45+y
	uBiZx7gA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFv2-00000003qjf-3L3f;
	Sun, 06 Dec 2026 17:21:00 +0000
Received: from mail-dl1-x1246.google.com ([2607:f8b0:4864:20::1246])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFuz-00000003qih-28H3
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 17:20:59 +0000
Received: by mail-dl1-x1246.google.com with SMTP id a92af1059eb24-1b5d5ebd4f4so5249557c88.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 09:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577656; x=1797182456; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bkYfiXMPQbDHHADo6ZYwA0x3Qwnthua9oh9ZMTNSkqI=;
        b=QXaTWVDNzZNq5Hs2JAaSRw/0LKrsTBBlauWBxOmqhzMolELHrJlIp2gBfCyGVh3fVC
         SPFeQ6jy9BITYBXzGX9o/z0anHhquF32zWGsVaVvhMThQLioAyKk3bBefMaey0hUVqJR
         YtBz4ZOj3HuMd7JoypzKztKt6aIMPCUBV6cLm6rtbHzosB20QvyIncOdhAeB4LHO4/ml
         c9FSHpBthFhophefRrpGBec/TAdYetCysd4lFrPotcARBKVGaNW6vcv4DQnsVt1Fb1/3
         v9PK8UUQvGD9Wg4f+TlT9+XqmGo0mfNyuW/zQh0zisPnOHQ6dXKwX57We9f+M9RjXO3V
         UP/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577656; x=1797182456;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bkYfiXMPQbDHHADo6ZYwA0x3Qwnthua9oh9ZMTNSkqI=;
        b=k+BjMFBY7urJQCK9c77T2tkNP93TKgnWA9tAG9W+gq3uf/R3SyQkxlJjy4AnCOXijr
         8fs7rK0Kx/SQYlN86L8/YwGyH6PU3isV4Xj8NZxvrreIx0LfGBbqKh2GH867LhoKb4X0
         GlwUVZIk5jcXBnu5WnYmlX51y8wSglTDKz3ubgiG3QTxZTE4XxwjiR9mX2ngmZ6+fPcy
         dkY10SJJD1MxURN0M2s1UHXad2SjNnrp5QYEHtFPRXVGvU8GvaKLhzWzSDrzYbhQWXwR
         uwFBEsvXRSDYwd1fSnyhpIyj1Mlin8qTImoDy8oiowH7icVmmplxHc7bRlRSN6GLTdAT
         khVA==
X-Forwarded-Encrypted: i=1; AL+hErEsua9/VZJJw2QZabgME+EHlQ/Zj/XzkK32MPg/YBfQExZhde+EB2ZWzSG7VAqNlLrlcAM+uPNYaGLHMmuojsWz@lists.infradead.org
X-Gm-Message-State: APuU4Z/vR/nPsaNllvZHEmJwnk2gFu+TydWqUrZLLM5dEDjSZ2EFv+V6
	68cuFk0ba5lyHSx/4cL1GOo/PvoOSilsky/5cfQ+Fk2zMKX8QW+BzObEyK88E30rCRWsMBiUtFY
	QBdEYCsS1Hw==
X-Received: from dloo28-n1.prod.google.com ([2002:a05:7023:a5c:10b0:199:f7f6:16f2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b14a:20b0:199:4f68:7710
 with SMTP id a92af1059eb24-1b5d7064481mr7655712c88.2.1796577655780; Sun, 06
 Dec 2026 09:20:55 -0800 (PST)
Date: Sun,  6 Dec 2026 09:20:49 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172052.3906812-1-irogers@google.com>
Subject: [PATCH 0/3] pinctrl: Set missing .owner = THIS_MODULE in modular pinctrl_desc
From: Ian Rogers <irogers@google.com>
To: "=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?=" <rafal@milecki.pl>, Linus Walleij <linusw@kernel.org>, Sven Peter <sven@kernel.org>, 
	Janne Grunau <j@jannau.net>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Neal Gompa <neal@gompa.dev>, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_092057_549142_E0A4B8A6 
X-CRM114-Status: UNSURE (   6.69  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pinctrl_init_controller() copies pctldesc->owner into pctldev->owner,
and pin_request() / pin_free() in drivers/pinctrl/pinmux.c call
try_module_get(pctldev->owner) / module_put(pctldev->owner) to keep pin
controller modules pinned while consumers hold pinmux reservations.

An audit of all struct pinctrl_desc initializers in drivers/pinctrl/
found three modular (tristate) drivers that omit .owner = THIS_MODULE,
leaving pctldev->owner as NULL so try_module_get(NULL) silently no-ops:

  1. pinctrl-apple-gpio (CONFIG_PINCTRL_APPLE_GPIO=m)
  2. pinctrl-max77620 (CONFIG_PINCTRL_MAX77620=m)
  3. pinctrl-bcm4908 (CONFIG_PINCTRL_BCM4908=m)

All other pinctrl_desc sites without static .owner are either bool-only
drivers or assign .owner dynamically at probe time.

Background: Following the Linux Plumbers Conference discussion [1], the
__must_init macro (wrapping Clang's require_explicit_initialization
attribute) has been queued in driver-core-next for v7.5-rc1 (commit
b8a53320a885 ("Compiler Attributes: Add __must_init macro"), alongside
its initial user on struct kobj_type::release). Fixing these modular
drivers now prepares for follow-up __must_init annotations on
struct pinctrl_desc::owner after v7.5-rc1 lands.

[1] https://lpc.events/event/20/contributions/2392/

Tooling note: An AI coding assistant helped scan struct pinctrl_desc
call sites, verify Kconfig tristate eligibility and Fixes commits, and
draft the changelogs. All three drivers were build-tested as modules
with LLVM=1 (pinctrl-apple-gpio on arm64 allmodconfig; pinctrl-max77620
and pinctrl-bcm4908 on x86_64 allmodconfig) and checked with
scripts/checkpatch.pl --strict; not runtime-tested on hardware.

Ian Rogers (3):
  pinctrl: apple: Set pinctrl_desc.owner = THIS_MODULE
  pinctrl: max77620: Set .owner = THIS_MODULE in max77620_pinctrl_desc
  pinctrl: bcm4908: Set .owner = THIS_MODULE in bcm4908_pinctrl_desc

 drivers/pinctrl/bcm/pinctrl-bcm4908.c | 1 +
 drivers/pinctrl/pinctrl-apple-gpio.c  | 1 +
 drivers/pinctrl/pinctrl-max77620.c    | 1 +
 3 files changed, 3 insertions(+)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
prerequisite-patch-id: 966f215f53d656dcba12a732318ffa81f727cb40
prerequisite-patch-id: 4ee682f4a68b627e44d1974ad553f2575020cb9d
prerequisite-patch-id: 26f9350dcd783c8ffcac88f7e3e2f1d028a199a5
prerequisite-patch-id: 982ad0108955f86a3cdc1e2cfe8e15dd9574f8b1
prerequisite-patch-id: 78896b3cca0ee57ee1f3b5e933db6f5418ab9733
prerequisite-patch-id: b9293b0b5bca13bafa0bf5eda354a710215d8ebf
prerequisite-patch-id: dad780e4bdec405329435dd8fbadf4b4b7ba5891
-- 
2.56.1.915.g69d5ec7298-goog


