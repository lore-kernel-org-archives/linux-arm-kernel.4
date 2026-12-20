Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB0C0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 15:38:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nRTr1wno;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gfikN3Gg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lVHmkqNkgLzvyfAeoDVU3/3xdnbaiVQoCnhRCGK1mlU=; b=nRTr1wnoOf1jPXhfK+H5ATK3e/
	WZstABvkPofsburrc4ijSvJ3dtPr4/xy/sw98KWpKEmmHDf2rJkqp8NhFVYxcSwJu9DpARAcKEu0c
	kJ+8FEi9smC0htesuqxCIDNebnIWbz3LbVonzrBWWJHmV8CRV+7cC8clo2Hl9Ol/U6m3Rgd7fJjBr
	ic58QGqwV2v3RnCkqxZqYDGBUZOqV/xJeAfvo5f99UrbHM7uJXLFPNswq3t8kthFpdaoLZzNSW0tI
	nrJUvipGhXrg2oH9diKDQt7XqwEQudgtZEF/l2qjLsd0BtsTfS1pX/hTXWjWD6O7gYlIJRb8lLo0s
	TuS0MnBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIzi-00000006SyQ-2hjf;
	Sun, 20 Dec 2026 15:38:42 +0000
Received: from mail-vk1-xa31.google.com ([2607:f8b0:4864:20::a31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIzf-00000006Swd-2tkv
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 15:38:41 +0000
Received: by mail-vk1-xa31.google.com with SMTP id 71dfb90a1353d-5f1d78726f5so870171e0c.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 07:38:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781118; x=1798385918; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lVHmkqNkgLzvyfAeoDVU3/3xdnbaiVQoCnhRCGK1mlU=;
        b=gfikN3GgYHxdbLaOUDvCq+HZJ0AZKjLNxlQ0+kBmUCRy+MLPdb3ZSpLXZ2v86bKcVJ
         3jUO2QD00rExZn633VLP1x8OLIXdI9ssFJGtC1l6Fw7kfD1NG4cOgxlg1bcn9eTzVBNQ
         9hxyLhPLtmMY3BzP0XK4W2uwfh5LafbUT0sacO2lPjzh6V52qu+BokiOkRjZGX4D6N9h
         BbdAtfb+iUdj57FNmzsBGhptPhoNm7Yr9nWZVs332azBfzGgTOtewNwu+9aprO9OFszq
         JE5kbVc4SGhSjzfwN+bUlrHCrvUPO7c1Sx2v5YCAuwhEGfgW+0mhLTjZ+V+qN2crmyOB
         ciYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781118; x=1798385918;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lVHmkqNkgLzvyfAeoDVU3/3xdnbaiVQoCnhRCGK1mlU=;
        b=bvXfJVpgve1TpeU9pRDLk98slJG2jzZGwEwwYMlF7y5hnaxj5ctVnBYrttxI4ks+dM
         TxWdhq8JmnCKGTLS1/rYFJj1dkNFflabfxYc9316sGdPDrcFHOMp19ZwOdrrqYPHC4To
         Hds0DgoSyo1AzWMsVscc5nchgK856xkKxG0hRHUTYtvxitWv1hqCJXGVChORWFspRVPp
         rd3QfwrzwsEG2ysgcrh0/50XwC0b0NyjZu3/Hm/+TwA5jm9VRdrX9gq4Rw363/tawCaJ
         jncGM0yFRs72z4XJe6T5iTIkF1sooLlO3iYacZYpJ31UR8t2v5qCtHopB0Oht8UMirkn
         SRNw==
X-Forwarded-Encrypted: i=1; AL+hErH+6AArbguzNiHj4l4x/+cPdGg1NG5CBUsvkCLLBEPZBwcpIV+OXrZnT807uN8/5H76aZafCEHuY0X/lKRqcb0k@lists.infradead.org
X-Gm-Message-State: AB4q+uEZxiVLtlt5uCsuiAV9IzbKELK9aVPlF71Frv6TwZLnJ5nuEuCh
	Bpa1iCWDPCS7x7qUkFm1o67jRUYvL92Fq7csGrKMzA9Vn9ufI1D9Bzxx
X-Gm-Gg: AZFdTZdHREy2/5FXeKB5nknxhgiyzAPS3WIpOUIuiwOiD22YEHyQHMnl/qGesq/W5zy
	trLgq5UNPnaV5XYsXoZOVZut3lGJu0/z5Rn3evaT1CkepgfFMHYISp3R7WKfAbvgnPj/F7LrxyB
	+u9+zhMWcRz6Ks7nYcydGds7d4k52O23U/unlesUDJCHTYaFXt3fstWHIydyTvjksTAJBfjYEZW
	+OVvR/ssxZ+ftyVAkG9G9X/VGYlAxoClLjGbDtmg4XqTG6K7KHuwL9OEG/gqjXQkyh/3RNCu0OW
	g//lkgAheL1aLWkxczx5F6BwSqCJCoe3Dba7QZIkvyxCBaN8CFnphIa09gTtlziSjIYKxCmZqTP
	wshxhcwDOWVJn/VCCE+U7CcZJ9RiboTFH18N6wuPa73jJHlRDLV6tj//srgoxQ2DcFC84BfmS7s
	1/1o1b/TYty8gAYN74JSNj3yjJUwUk+ZDUpbTSBrlEzURULfMSLj/wg6ZMUiVnMDqxRuTXs2/fV
	P82dv1j1oMfWs5Hbbeh2v05CZqRdfaS3Q/w+HinRQJ8VbrfS83ZsVzCIynFlvX+MHKnz+SA0d/g
	TMIoUsquyQw8UaHxpbKvY8+0JoG96Bz6JiOpsALUrEr92i8/WQzJ86PpAi0MtYracWKr4SjXwAi
	2F6mx9oLGuGxS3EZnZ9QBgEjaxMHQDVZFyxzpoEVeWVD/SCbzobKMy6G+u4hLO2HIm1e5+/nsek
	YlhVpnvS+YHUWnSudSW7avFNuBdvEvYyzErj9YZVKmXAGS
X-Received: by 2002:a05:6123:2c5:b0:5f0:340b:a282 with SMTP id 71dfb90a1353d-5f1d89989b5mr1544257e0c.19.1797781118387;
        Sun, 20 Dec 2026 07:38:38 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a36b2a17c2sm475195241.1.2026.12.20.07.38.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:38:38 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Russell King <linux@armlinux.org.uk>
Cc: linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] ARM: kirkwood: check ioremap() return value and unmap cpu_config
Date: Sun, 20 Dec 2026 15:38:26 +0000
Message-ID: <20261220153828.26048-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_073839_743684_604628C1 
X-CRM114-Status: GOOD (  10.45  )
X-Spam-Score: 1.2 (+)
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

In kirkwood_disable_mbus_error_propagation(), ioremap() is not checked
for NULL before readl()/writel(), and the mapping is never released with
iounmap().

Return early with WARN_ON() if ioremap() fails, and call iounmap() after
updating the register.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-mvebu/kirkwood.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm/mach-mvebu/kirkwood.c b/arch/arm/mach-mvebu/kirkwood.c
index 73b2a86d6..a0a1cf0dc 100644
--- a/arch/arm/mach-mvebu/kirkwood.c
+++ b/arch/arm/mach-mvebu/kirkwood.c
@@ -152,7 +152,10 @@ static void kirkwood_disable_mbus_error_propagation(void)
 	void __iomem *cpu_config;
 
 	cpu_config = ioremap(CPU_CONFIG_PHYS, 4);
+	if (WARN_ON(!cpu_config))
+		return;
 	writel(readl(cpu_config) & ~CPU_CONFIG_ERROR_PROP, cpu_config);
+	iounmap(cpu_config);
 }
 
 static struct of_dev_auxdata auxdata[] __initdata = {
-- 
2.43.0


