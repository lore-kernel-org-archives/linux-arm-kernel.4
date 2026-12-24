Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01DF606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 11:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yHQKMHVu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PDB6DR1T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Date:Cc:To:From:
	Subject:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=aEeHsg/ohPkLMWOqjojm+HG6b0gK+qjqtIomqXaxtN4=; b=yHQKMHVumiw5RsinwxAUZAvJKZ
	Bmp9FitZUNXepvhL5Nkw9td82CJqb6eRC6PdNwXkJfzW6VDjJq/rYG+/Vbf51YjJ+0X3XR3jh571P
	SV2FBJFCz2wTVFufNUxl8/Xx4f0UfGrkRk+ug46UdDF30YyIvgnskzDfo5AMJ+IDkmK1wFYa2B/pf
	BGuzD19SgvUg99SEoe3z5++7kNw0lega+6RJPPdLGWqow5Zj2TghTBG5E1DWlGwhx84jwp+/CQhXU
	qn4pC2uYfxo65LJApC7q5XBW9YeUKu1ONLABDH/MhIrYeHf6sFMpfoHgTgwuZUWFnkdbnQPPF0RU5
	lLZAHLrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghCR-0000000F0JK-3VXa;
	Thu, 24 Dec 2026 11:41:35 +0000
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghCM-0000000F0Ik-49I6
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 11:41:34 +0000
Received: by mail-pg1-x535.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so1330069a12.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 03:41:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798112490; x=1798717290; darn=lists.infradead.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aEeHsg/ohPkLMWOqjojm+HG6b0gK+qjqtIomqXaxtN4=;
        b=PDB6DR1TyBgd21heVe5pb/D3Uo/H2W0YJY6Hbm4VTYYJAazENK0GIVKfGj937jcS6Y
         7uzrOXZz3R6HBy5YRannla89hyliwcYFjCHFk1nzbxdLu+SaFuglAdK45Wp+N/qKO3Ly
         9QszT8oS7+zKu4kyVA1VexGjsfZSUxvzRCd444lq3aUsAOfIbO137e2GsNdwLXnaya5R
         xO6jSdEeqybgPr9O1EKbNsEPmNIKuwtfdJly9MCssS58TrQxq9Rak9MuFLDVjY/pptRi
         UI2Kit3F9dmA7DR4ayj1jV+ShASh4wKw0qYnUqaTv4VGjmvnyF+PUVCH72X2qimusSKw
         BfpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112490; x=1798717290;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aEeHsg/ohPkLMWOqjojm+HG6b0gK+qjqtIomqXaxtN4=;
        b=PH7ozyNK3uz9IcbhD7xnYbJBNWmjEO+4yzx0I5dJ/Y1uGoyvufK84Dp8xl10q+fEMh
         4pBAnchrrELJjz55la5GWmsl9HGkZSQCCsOIWXKf5E+Ejt5nEWbDIOn+6rjgHS72Qvpz
         45tx8P1519NSqpdw61Jy82KFzIzjo8OnyV5cvuFNVR0MdEWMG7rOD68iHchsNDYSfWYZ
         1HfzLrisaFnqFrxE46h1vMpHsGJxQi7TAUUpshMmh62WB1WvGkAOvC3yFQ/BXmkxJUg0
         t9lKhv05eXL5hZocUr2vIWXOthHcf0JR3pwPf64WRwUEHpZ6l2D0ImUJ858rVGv80jE4
         gnPQ==
X-Forwarded-Encrypted: i=1; AL+hErFl5BOIfvP/0agM8VeE+96P7cVvinjeta8TwOGdiqQL8rDb71i+Qkj+nF0zpSFofR2HJFSlbJj8t8HIZVKj+W4a@lists.infradead.org
X-Gm-Message-State: AB4q+uFsuXaEGpO4pPat8MlIVb8Yqtzh/QdFSWsrWW7EU1HltwVHlRP9
	6Q0uvMcSUyFUm9cmHZ69EVBapLJWD+bgBbzriRZgRlN/B0cT45nq/w46
X-Gm-Gg: AZFdTZdydUCnjb/7qBFj1RhSb2+/a/CoENRv1QKRmWW5dOpBry/TlwEVZ94Ke/sKxlS
	DYq+xHxISo5v1w9xxLm6VM1XslE1qRfVj6SAqc0k1jTBM2XgunC8RWFr1nSvUS1OrWcS07Sxer2
	L90aAHy5nfQwhZLKzA+NcMQb1ju9Dd/jzm3uwpgvRT53FLQrshPfpPuappYozbClgWJ1tGaUm/v
	mFmKiEU1kKE8TkrxO8DbL3CJiHXUfG3OAzZRRDqBcnAJ9reJZ2Nez+vtSifxWDfFiUjZQkdhlXy
	GlGxeWglL6PQF9GnPQ385kkDj2Zi8pwpwpU2Cy3GpF2XJ+bAUPlUuH3wjQH5CUtNYv/sIGzurXx
	9QfF0k0dYu5ZehKTXTdckZXkdIfn5AkJn2WGKjPd6sKqj+EKQCsk6KkIBTpCrIKkYcWgRvpm2Vm
	s/PSLBW0BeQVCrE4UlNcp6PEjCaNzQ2WqpmgCEXj3bWzBBIseiy90He4T7VfFiyq3E4XKGTLaCW
	Os7qfjNNCACz9c3I7niK3ogOJ1t27SHtqupx8jNPKa+dMOpw2Z7LRZz141IzPt3upONbnEejXJ2
	D1szXQug879f8y9kDdjf0AgfcTEgualFwrcgb9ORxTyAldF+y0OqgyT/aph3+w==
X-Received: by 2002:a17:90b:1a8b:b0:3b9:bf5e:470 with SMTP id 98e67ed59e1d1-3bbbb48d10fmr7318212a91.27.1798112489946;
        Thu, 24 Dec 2026 03:41:29 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba3ab9bf0sm10151791a91.2.2026.12.24.03.41.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:41:29 -0800 (PST)
Subject: [PATCH] pinctrl: aspeed: g5: Fix device node leak in
 aspeed_g5_acquire_regmap()
From: Alex Guo <alexguo1023@gmail.com>
To: Andrew Jeffery <andrew@codeconstruct.com.au>,
 Linus Walleij <linusw@kernel.org>, Joel Stanley <joel@jms.id.au>,
 Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>
Cc: linux-aspeed@lists.ozlabs.org, openbmc@lists.ozlabs.org,
 linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 11:41:24 +0000
Message-ID: <179811248406.3895808.14618665885184965502@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_034132_984965_028A4AE0 
X-CRM114-Status: GOOD (  15.42  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

In the ASPEED_IP_LPC branch of aspeed_g5_acquire_regmap(), np is obtained
with of_parse_phandle(), which takes a reference on the node. When the
parent of np is not compatible with "aspeed,ast2500-lpc-v2", the function
returns -ENODEV without dropping that reference. The of_node_put() further
down is only reached when the check passes.

This happens when the device tree places the LPC host controller node
under a parent that is not an AST2500 LPC v2 node, for example an old or
wrong device tree. Every attempt to acquire the LPC regmap then leaks one
node reference.

Drop the reference before returning on the mismatch, as the GFX branch of
the same function already does for its node.

Fixes: eaffd32bea0c ("pinctrl: aspeed-g5: Adapt to new LPC device tree layout")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
    Similar fixes:
      353353309b0f pinctrl: single: fix refcount leak in pcs_add_gpio_func()  (of_node_put() added on an early-return path after of_parse_phandle())
      e825c79ef914 pinctrl: renesas: rzt2h: Fix device node leak in rzt2h_gpio_register()  (same missing of_node_put() after a phandle lookup)
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/pinctrl/aspeed/pinctrl-aspeed-g5.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/pinctrl/aspeed/pinctrl-aspeed-g5.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/aspeed/pinctrl-aspeed-g5.c b/drivers/pinctrl/aspeed/pinctrl-aspeed-g5.c
index b0cba0f3e17e..9fe328c2e121 100644
--- a/drivers/pinctrl/aspeed/pinctrl-aspeed-g5.c
+++ b/drivers/pinctrl/aspeed/pinctrl-aspeed-g5.c
@@ -2652,8 +2652,10 @@ static struct regmap *aspeed_g5_acquire_regmap(struct aspeed_pinmux_data *ctx,
 		np = of_parse_phandle(ctx->dev->of_node,
 					"aspeed,external-nodes", 1);
 		if (np) {
-			if (!of_device_is_compatible(np->parent, "aspeed,ast2500-lpc-v2"))
+			if (!of_device_is_compatible(np->parent, "aspeed,ast2500-lpc-v2")) {
+				of_node_put(np);
 				return ERR_PTR(-ENODEV);
+			}
 
 			map = syscon_node_to_regmap(np->parent);
 			of_node_put(np);
-- 
2.43.0


