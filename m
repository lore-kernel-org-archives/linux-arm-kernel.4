Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF8C606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 04:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=diTsMRlp;
	dkim=pass (2048-bit key) header.d=null-ptr.net header.i=@null-ptr.net header.a=rsa-sha256 header.s=google header.b=MVMc8DLo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Date:Cc:To:From:Subject:Message-ID:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=32m8v/xGB1FbmEZ73bD/8oJoQC9xlsiJpFEkCvnRiCs=; b=diTsMRlp5NHWOuttKAbixziyc7
	aX0PfS+BgvlR355Lbirl0071fhmEoubQIInT71gmYXF2XBw94LR+DOHrEUgDyXcBD4bH/CpvumJC0
	mq3atOp3zG0pocADkouzvgSgP1KuLEXeFDLMDyz38woE/dfEqIc+vJvvlVw3sv6dMJtFlkTHddos2
	GNyoTMb7PA8yyvqLvgcBfTFEQSr49NkiHxsM6BTIEvkqzcXdG9ShwjWEYGz3AmXqCy5aoXxfrkm9W
	fJ0ASN5zNKsjlxjO1jX/UjqRIvwmLXjzcE/hyA/5gymd7yagTKQpLvapAeVNCl4FzGEWHuYiKr+qI
	6cWCDPkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYFRv-00000006ZLQ-3qhY;
	Tue, 01 Dec 2026 04:26:40 +0000
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYFRP-00000006YuM-3xIm
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 04:26:13 +0000
Received: by mail-pg1-x535.google.com with SMTP id 41be03b00d2f7-ccca948203aso7649871a12.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 20:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=null-ptr.net; s=google; t=1796099166; x=1796703966; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type:date
         :cc:to:from:subject:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=32m8v/xGB1FbmEZ73bD/8oJoQC9xlsiJpFEkCvnRiCs=;
        b=MVMc8DLoo/U47rFsDc+OzEiK6JnrrAJEVD9QrFwwGRheE1Wv3gbXFUnm1hMO70tK0F
         3H6WmpqL5vKN3coX4v6ofdVtzsIA11kDXFmtUL3sOjZY6UcIu1QVlWuhmRlZTLE4Mu72
         LY7pxCjaTo4qMXuH2DOr0n3Yf2a8fyAxMt1aX7fRza6DYbq/CIZrXcYGQuCUT1nh7G9x
         BCwDz636WOz/XojrUiBrNus2v86/vCD7MHytzEjHtXO5KB2zsLwnGspx20x9by6u/3sC
         SJavSXzvElKnd0yBqBELVb5ONt5m11facvbySNYD6izwvz2uUKnRUfH13ILtq9ffYtX/
         XwLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796099166; x=1796703966;
        h=mime-version:user-agent:content-transfer-encoding:content-type:date
         :cc:to:from:subject:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=32m8v/xGB1FbmEZ73bD/8oJoQC9xlsiJpFEkCvnRiCs=;
        b=mt0/Qn0I7q/tBhtWZSEpmiOY2wbbQ5nPBk1Hqw4EMHRJOHsJJGtXXveP+wygjsSCzY
         n5JZG3k4Ur5rnlWUHOqVe883mIjZpIWxNvdzP9wl8PAD77EkXqs4/DaFI1FQkEkvQWEo
         Bvb2XBJgtF73JkQOwUFpzrEZC4GRhQ3OVnEPlPk6Jh9MMy85/4rmnOa949M8aniR6dsr
         ZlHAAY/2GX9ZPOUXTh/k6l2M+Vkk0Z5zauu3sIULkQ4U3JOSs+qxoZqlh2JH7aHGtAVt
         CUW7x/ie5hv+bWqMETC9Pc84UC/RJWK88YSD7QWAI2KoT0oOact5gcxY8AxYnpjIUyYf
         swpw==
X-Forwarded-Encrypted: i=1; AL+hErGYv6n0B2g3527+GIxRw9ro+xhWE1vmoqEJ1yA6iSKwE2i57AUwffOSoKygOn+sGks4ksVynu5FTLSuosO2b++y@lists.infradead.org
X-Gm-Message-State: APuU4Z/KB9lPBJH2pDRppzw6hy7TyXOo7pYP8LgsVl4ALnCkZYZI1XkF
	kZL8aJGxI977IBmnE6WYTsG5vPimAnmbZJqfItY+lC3am6dMAMfaHDhge8ixSZSvjUc=
X-Gm-Gg: AZFdTZd4i3LRSElVkehIe8NPKyxSMytDa4ACQgu45pTnDcj/gf6JPA7/yJirsTbmcXL
	BxP28sL2TjRKxFb2wJ7k7CrAMr45Gz4tnFnwowL8Fdf83g7lYccYTZ1+lBurjqQfdjDRKWyDbk+
	jPe9pSWzFN/xsG0zL8hzaubzlT1+tG0NpMPPkP0947XTp7U6uP4Nwtd2WUpARrKdAhch9AxGBVR
	jyEAbBHhNwLLOH3Ogxg0y+t8DL1/iffNVdbypaX+scCRMxuW0FmhYXVvWAoklq/EATgISwm3B5g
	YfPyxVTnHBZQtegqROZi3NF2U2eUbKhJVdgzX87lVIzqp29ORJe+Es0HToizaUF5B1Sg+bi/w1a
	XEWf5LkixrlF2NyfDgwKS/K44ahJCXOjCucok0zUK/7DsF72FbA1cnej33fb970eyAcDfdjn4gn
	x8Uxe+7RHAA7M586n5G7i/onK8d2fqQz9/LgtWd3zAWpPjSZE1IlpRUcud/6NvUEBfFoPj3CvNL
	2Lt08j8mx/tdhb0HHdRAr6OLCeGOZlImKkxMFmAQ05H79VjqpzflB6+32bo2e9jXdKu1EbGpOe6
	TufZrG2gziGdeisIrzJqXVwuNMP9j1QRglBl8jUG7Qzm98QqeAPPX7D7Hndmu3Bes8pALU4689D
	Qi3S9rD9VGDiHB0H3
X-Received: by 2002:a17:90b:17d1:b0:3a8:a98c:ea07 with SMTP id 98e67ed59e1d1-3b41c8e1735mr31830529a91.13.1796099166207;
        Mon, 30 Nov 2026 20:26:06 -0800 (PST)
Received: from ?IPv6:2601:601:600:2b0:23b9:73f7:5a72:1c44? ([2601:601:600:2b0:23b9:73f7:5a72:1c44])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b56bb13205sm11978104a91.14.2026.11.30.20.26.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:26:05 -0800 (PST)
Message-ID: <e3be928630ea2c4f8b97c744cc1ae9380087252f.camel@null-ptr.net>
Subject: [PATCH] clk: rockchip: pass the mux mask, not its width, for table
 muxes
From: Dustin Lundquist <dustin@null-ptr.net>
To: Heiko Stuebner <heiko@sntech.de>, Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet
	 <jbrunet+clk@baylibre.com>, Jagan Teki <jagan@edgeble.ai>, Elaine Zhang
	 <zhangqing@rock-chips.com>, linux-clk@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 30 Nov 2026 20:26:05 -0800
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_202608_051015_7152C8B8 
X-CRM114-Status: GOOD (  10.08  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rockchip_clk_register_branches() passes the mux width to
clk_register_mux_table(), whose argument is a mask. A 2-bit table mux
therefore gets mask 0b10, and because Rockchip muxes use HIWORD write
enables, bit 0 of the field is never written.

The only MUXTBL user is RV1126's rgmii_mode_clk (CRU_GMAC_CON[3:2],
table { 2, 3, 0, 1 }). Selecting the /5 parent for 100 Mbit/s RGMII
writes 0b11, which lands as 0b10, the /50 parent. The clock framework
reports 25 MHz while the MAC's TX clock runs at 2.5 MHz, so at
100 Mbit/s the link comes up and receives, but nothing sent arrives.
1000 Mbit/s (0b00) and 10 Mbit/s (0b10) are unaffected.

Pass BIT(width) - 1, as clk_register_mux() does.

Tested on a GL.iNet Comet (RV1126, RTL8211F): with the fix,
CRU_GMAC_CON reads 0xc at 100 Mbit/s, and traffic passes at 1000, 100
and 10 Mbit/s, full and half duplex. Before, it read 0x8 and nothing
was transmitted at 100 Mbit/s.

Fixes: 30d8b7d43c84 ("clk: rockchip: Add MUXTBL variant")
Cc: stable@vger.kernel.org
Assisted-by: Claude Opus 5.5
Signed-off-by: Dustin Lundquist <dustin@null-ptr.net>
---
 drivers/clk/rockchip/clk.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/rockchip/clk.c b/drivers/clk/rockchip/clk.c
index 10df21178ba4..19f737722ab1 100644
--- a/drivers/clk/rockchip/clk.c
+++ b/drivers/clk/rockchip/clk.c
@@ -546,7 +546,8 @@ void rockchip_clk_register_branches(struct rockchip_clk=
_provider *ctx,
 					list->parent_names, list->num_parents,
 					flags,
 					ctx->reg_base + list->muxdiv_offset,
-					list->mux_shift, list->mux_width,
+					list->mux_shift,
+					BIT(list->mux_width) - 1,
 					list->mux_flags, list->mux_table,
 					&ctx->lock);
 			else
--=20
2.47.3

