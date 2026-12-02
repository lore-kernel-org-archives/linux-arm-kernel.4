Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B58A5606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 05:01:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nDW3cPf+;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=b96Gb84k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rpp4QcD2Hmr7Ng4vvd+1djUmevhzwb1X1+/SPihul0M=; b=nDW3cPf+b0OjF6
	0xzo9TsP98w9c20vr8oA6GKA2t3gsxPonJ1xY9C9ch6Ic/LVfgrcGAJx6JEEabgc7RTUdZep6Ac9g
	TJQwhHk8xBLTUH8NAfW9BE/a3G0MYm/o26kLHiNyZKY2VQQ2/YHJNgvImJiB+KpcQCksCEEUZ5IuX
	QfDBgcGr10e0Jai6Ay2XfCO8lGoiVsU0miFFw3ZuuT4uKJYFFaJdxaJIGGcUaN89WXN9wkJ4o4b0w
	viE0/2QhEXUwHbDKckVojUmbWNzfpBbZB78DXfpYih9mbM8bGB4OgHY1+DEpT78QtfCSjFJMoB2gn
	OIshpXzJWFiQjnEV3OGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcSs-0000000AErH-3Ct9;
	Wed, 02 Dec 2026 05:01:10 +0000
Received: from mail-pj1-x1064.google.com ([2607:f8b0:4864:20::1064])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcSo-0000000AElT-3XjP
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 05:01:09 +0000
Received: by mail-pj1-x1064.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so1104605a91.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:01:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187666; x=1796792466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rpp4QcD2Hmr7Ng4vvd+1djUmevhzwb1X1+/SPihul0M=;
        b=q/YrE/JJaSFwwFg0Q9aeua5lCZKzm+O72o0pfZnxeEkO7KFcOrotNSNQNxhytCh7dQ
         ZSTxdQrU2FNWkrFWNpPA209ErSUWKGXPNOM63uyJzCkjQm7sB2iNA/fbBuIJWOI3/izB
         +tB+42EpQpJ4KITSN1TigyhwDFdv+QoZXFzBjV7VBMJEFMWEaNXZ1KChHMXe3lQuOZ0f
         LXNWhoYuImFU+bxsML4hp6R/PA+KY5krrFqOk/jq5ikCX6QMwl/lNtjoWzfCQeiXRu1V
         PrUerv8LPrLM5sDcgYixu2QkLs3MLcJdq+8wosICEcc06y5g79R12CxD+sxE8nfBesqE
         UsZg==
X-Forwarded-Encrypted: i=1; AL+hErHY3jEtSA4y03Vhr8etZxodYzENOn+HYZbjTZ6upgeEnGcrfD3WQPJaTG44JMxkXlht1Jv2qZw7JeCmUZX/xzGI@lists.infradead.org
X-Gm-Message-State: APuU4Z/3w8wCE/8mryfenr1OxO1jaNtV6yx2WwjqSXUPogwLpIt/m5F3
	197UP3cc5XmoB/3f/vzo5mSNSpB+gG+V8NwmVBT78eBiMTVjwpwTowveY556nhMC5hEXsvFKguY
	fuY36fu2fwjHp1CeW1fiyUeIn1J76H8oCY4L1iD09WlG2MKI1lEq4LwvJYgk+6VGyecnx31i1wu
	8QrAgWz3oQGekG6N0QGCBJXIM0xT1P1QsVnw+vv9A0cGWEylyBfpgpRp6hVd+bA2IVjDwMjzMD7
	TdyhlBpqOgxi92xvm6JO4NOgXvgJBsjIgw=
X-Gm-Gg: AZFdTZfsGGZOI0w2kKNGNI0qODNfQETBL7X8OapQvL5dH6mY5oYHYF7h3Gijd1utq6s
	Goe3Hb2Q3yLrBHV8WSQXjCP+TRWAi15mgltMVRjNBuligLuCBK4q6X5Z+9N0BXs8OL8HsozxoKY
	xeh95hcLKuHzoPgWhhQZmQ1Jjt6KDJTnGIfGY29soNfiLgfkklWmi8229Rgh69YamScScBmqJq/
	4TKOVYSiAfj3Y16OKEhZAedmn9HnQskLh9794ti6XHaS+yyaI6hImfqY217/BOp1lDFknbckV8V
	kxgLsbU6aVo0WHeHDyzLl8KL/H2qeEovhYYYYuPIPTHnoxWPPgG4pvW8GNtoucq8LJ8niOlNUOW
	X3qkPw0PKnCdx5lthV31akKS4tGHKu/HYj2lNEC2GHyCbd3Z0zhr/eiyoGO3VAu0lR8hbTojY6V
	oc+26O75ugFNudaDZSvdNMl12SEmNawH6ONtQRtn2gfmY=
X-Received: by 2002:a17:90b:4d0a:b0:3b3:b562:899c with SMTP id 98e67ed59e1d1-3b41c8dc9f1mr25409421a91.9.1796187665744;
        Tue, 01 Dec 2026 21:01:05 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b4062a77f5sm25532040a91.6.2026.12.01.21.01.05
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:01:05 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92125693bc6so247748166d6.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187665; x=1796792465; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rpp4QcD2Hmr7Ng4vvd+1djUmevhzwb1X1+/SPihul0M=;
        b=b96Gb84kgfmcTmn8OScmpiCcpO+M3D/qSWpWYBDFmJmsb0eIk43YSMfS01IlWd8mjs
         TvROG0xp6TrHwf86FWJjLUqyKh8n5n320HG2qJleMPEjgylkCKEfKAj9bjtvo/xQuZ9y
         rBZyJEmtKtHA1naupIJQsTh+R7hoTPzAz3UKc=
X-Forwarded-Encrypted: i=1; AL+hErEz4KmH15wK9yC09JHgpJtDRnKiG/+Sy3juvct2s0CtLL3ygvQPZW9ULfH/iouh0eEmIVF1EKeiqQraWfYIaVTe@lists.infradead.org
X-Received: by 2002:a05:6214:e8b:b0:91e:883b:cb2c with SMTP id 6a1803df08f44-92134bafe37mr711450986d6.26.1796187664692;
        Tue, 01 Dec 2026 21:01:04 -0800 (PST)
X-Received: by 2002:a05:6214:e8b:b0:91e:883b:cb2c with SMTP id 6a1803df08f44-92134bafe37mr711450696d6.26.1796187664312;
        Tue, 01 Dec 2026 21:01:04 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134bfe82dsm338198156d6.0.2026.12.01.21.01.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:01:03 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Rosen Penev <rosenp@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Hauke Mehrtens <hauke@hauke-m.de>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <zajec5@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <rafal@milecki.pl>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 12/22] ARM: dts: BCM5301X: EA6500 v2: specify switch
Date: Tue,  1 Dec 2026 21:01:01 -0800
Message-ID: <20261202050101.4063322-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-13-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-13-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_210107_502215_48B206E5 
X-CRM114-Status: GOOD (  10.31  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Florian Fainelli <f.fainelli@gmail.com>

On Fri, 20 Nov 2026 16:25:52 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Add labels to clarify which port is what.
> 
> Also set the WAN MAC address from nvram, which is offset by 1.
> 
> The port mapping is taken from OpenWrt.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian

