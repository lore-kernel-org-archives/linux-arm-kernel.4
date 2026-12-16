Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D89606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 17:29:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dGx3FAnk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kiFbp4Tk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FdihtdUwPUkPzLQI9oV+pS4wka07uIeliXUBUmk4HaQ=; b=dGx3FAnkpZ023DSKVy0eLiu7wg
	EUgxLo1AvsWsQfxEyU+hfznZIlokH3h0iRARxG6K6TJuNsnwwEXZrCEzwvhOEoGzHYGYIZ+idwScj
	43AeryU3YSyZzKk7ijim2U8khaUyQ4Fzo2qx6TyVpzViRaxagBc6tNsUBACx4RZwx5cYlRoTva2uG
	TNdUpaTvk/alVizq0x+Sdk3zHl4O1u7yLQ3t5HnaWAI4tql3NjE+OM+aeOTLpJ+cStRVvjU/+nEdb
	3o8IZJ4dz+o0/UkiAJmr3NH+QhT4dgl0UlnzD5Vv0SbIgSYIao3Hv6GvB/CLsmMJrq2GJLgxUtl/Z
	5feP18Kg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsp2-0000000EdGh-207m;
	Wed, 16 Dec 2026 17:29:48 +0000
Received: from mail-yx1-xb136.google.com ([2607:f8b0:4864:20::b136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsoy-0000000EdE9-2J2V
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 17:29:46 +0000
Received: by mail-yx1-xb136.google.com with SMTP id 956f58d0204a3-67db8985419so2421008d50.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 09:29:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797442183; cv=none;
        d=google.com; s=arc-20260327;
        b=ZJYYG/isdUjkB7YUklroQv0iXNW9FyNFFmZ7NiudF89qiu5kIehMEG5YECS6tG5rk7
         jAfTGwBr2oBzdrLhdMhgKzBXk9qPx2Sxl/vmSPPnBXsFAOXaLKF/Sqwmgc0P1sqVTfvW
         6PwDHLTlnGXjEohEUZ1rZ/ddRwRlNiXy8rdhcG9GFnVH7GuyURRUti5QPIiA6h8NKQsA
         LibPiHT+6yjYWd+v4AEOzD5gVKEAdzb5LWFUdZoxgVfomPucLRgS6VMMRReQb2IVq6xQ
         u1J7jn1K2JfVMdDHzqRkGqR2zcuMeuLeTPHzBMJLkaCm5XN3fJvZKHmWoYFDsPOouQmE
         Y/bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FdihtdUwPUkPzLQI9oV+pS4wka07uIeliXUBUmk4HaQ=;
        fh=Q1F0G7/FqcToexiQTKu4XRzavCwe391BnSsiJsHtQjA=;
        b=EG8BBHqQ2CPFeQZyjZMjVxg/nXxvIkywTM6ESwxy6ncgw5yiWBhBQs15e/uuQMVGfs
         WcFwBHHzTgj3UJ1vTr7gB4gWtYtT6VS/2K8ZuSl758Cr+5Vpi5HukiNU/sIwpPkJkQHY
         YSxGYg1X8d/oGwlpsvUNJpX1RJ8GafOoccPJswbiMxBOqptIeWGfQX5V8I58Ukxm8JjX
         FtQC0kTkyqiwtYi73OYtM+eRrXVzmlLvz2BNRa5F918lBDm75xvVTOJ5S1CtMj979i3s
         JLBrSgaqZreY6FkQZgruSTHa8xsVsZJgoXKEuQ0YabyV2Nei+Wrav3o2y84jgcDjN95x
         DTJg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442183; x=1798046983; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FdihtdUwPUkPzLQI9oV+pS4wka07uIeliXUBUmk4HaQ=;
        b=kiFbp4Tk6guHKiJWU1Nn67V19KHm55OtNQyrrTt/l3q4YRIK9qGuOl222TMHx1Kwv0
         JSw5kEFATQdetzm0oDzUrhXxc1g0LfFRc1SkIEdC2PjX1i1zibWm+v+yzNEOrjpCcs47
         w607UOHVtdEjy5QU3ooOhX1pDIp3EkQykaWECgjYsi0LzChK1b6gqLYleVQr0dZDmQjA
         HnejXkXWm5yPtXmUsIU/WkJ7uVB5Opcy7RX+MdFgkox0teweH0LWwzR/zat46IHOiIQW
         2/yEFCsSpEDxrwrr0rySgKBLzFSTgl6YmD2j9UlINUg/HN6FgO6de6BltGNI8v5/34jq
         bkhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442183; x=1798046983;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FdihtdUwPUkPzLQI9oV+pS4wka07uIeliXUBUmk4HaQ=;
        b=s1ck+GBGI8mNH6P1t33NnyQO9dePZQL9j0Y+KDJl5dDMO68zEfj87cItOmEKtnzX+L
         zP85lUYNmG3Y1lJc3a5Pjahi4eUDFEr3/gU/RRRKv/bDl04ZwnbEGRm+sjQL19YCIifB
         OEGyxBUEuSkV3mNmBRkLi7uEzB9jOM3422U56Bm37FroxsF+l20D4igv61KeC6oP30TA
         82yY/5PfvgJ12TvTS/HrK6Ih3aUnmdXPx1JLNCoRPHm/w541SsOlhGs86d7sJ1rRkMcB
         magzocLxVkA0nATkfYMqEzhFtlWPG5FG5rIfOS6ZOS4W+8w7sElU0asxu9xwaPggbu2q
         LXXQ==
X-Forwarded-Encrypted: i=1; AL+hErHEBkE6xniNoBR3kZliqSvot4A0eIe4LadDSRPtdUgfCeSIzN15vG/sZwkfPrl2h+EH2U9tE60VUFoujaOPzxE3@lists.infradead.org
X-Gm-Message-State: AB4q+uGU0zo/6GOroHscKHXZ5gHi9c7UpXxZTKgGuvDnhgAHDpA26ntJ
	V260TKoZCXo9s4utthlzYDpkawc6XNWWeF8x/lwbQY0zpmyLU3qoUV8kfGT8C7BITOdir+7HS93
	CnRr0diSVDQ+Dri8uroEA94StIaPlbqk=
X-Gm-Gg: AZFdTZduqqPhmwAlHe1e2qqIjHn6xNCqgtNMySKa/KzcvFyC9DRhELjfUZet8UkNDDG
	B28Po5678vPbCtzRf8crnc09kUQA4IK/2rgknx8uXugM2RuF+6F7VwX+BHM/nmLkQSpGXGwBkUD
	MbrQFDojdzwIXdaXHsmVOcpS6d9RgEsVQFbPf4JpiDI5TZ2Z+rIhwhGuPMX6C5uLegiPhL6xq5v
	W5kuLgl1LL3jAyGU1+21m7gO0qLUXJrA/NG28dGG4ZgotXce25fBOKgfRHCqbqBZNTBITI454Sx
	929ExlsZ2E2FpnIP6a+wxQp4xmMrRDwwf6Dgt94jCiqhXUMTfoEPYpRuU/U1ap2uKKMtqYETBAc
	GSTQLXy0XjtLwwo3KiQ26Y+bodv9zQwjlF/bEngYcZIKuWNU+6Oz4bqvV4L8=
X-Received: by 2002:a05:690e:1448:b0:67d:a798:40b9 with SMTP id
 956f58d0204a3-680a445d9famr1393572d50.16.1797442182740; Wed, 16 Dec 2026
 09:29:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211-mtk-ppe-mib-counting-v1-1-ed2b00f6ffc3@gmail.com> <179740248271.3136.3932309798674942786@kernel.org>
In-Reply-To: <179740248271.3136.3932309798674942786@kernel.org>
From: coderbri coderbri <coderbri@gmail.com>
Date: Wed, 16 Dec 2026 12:29:29 -0500
X-Gm-Features: Aa3M54qgBXEZSv18-dWgnv9-1Nh2XKY3b761OqHMcxDDfi0L6S62D1mPnACjMe0
Message-ID: <CAMpyy8qSN3Nyy=O8vrA6CPpzRQ9gg-B82SijyPbSiJBc5xoS=Q@mail.gmail.com>
Subject: Re: [PATCH net-next 1/2] net: ethernet: mtk_eth_soc: enable the PPE
 MIB cache
To: netdev-bot+sashiko@kernel.org
Cc: nbd@nbd.name, lorenzo@kernel.org, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	daniel@makrotopia.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_092944_587530_7A74A314 
X-CRM114-Status: GOOD (  15.08  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Could the MT7629 paragraph be dropped or reworded?

Yes: mt7629_data has no offload_version or ppe_num, so no PPE is set up
there and this patch never reaches it. v2 drops the paragraph and names
the SoCs the patch does reach: MT7622, MT7981, MT7986 and MT7988, all
of which MediaTek's SDK driver runs with this cache on.

> Would it make sense to flush with MTK_PPE_MIB_CACHE_CTL_FLUSH and clear
> MTK_PPE_MIB_CACHE_CTL_EN in mtk_ppe_stop(), the same way the FOE cache is
> handled? At least, the cache could be flushed or cleared before it is
> re-enabled in mtk_ppe_start().

Yes. MediaTek's SDK driver never turns this cache off, but with it
running, counts still held in it would outlive a stop, mtk_ppe_start()
would set the enable bit over a cache that is still on, and on unbind it
would stay on over a counter table that is then freed.

Turning the cache off writes it back: switched off at run time,
MIB_CACHE_CTL reads 0x6, bit 2 (MTK_PPE_MIB_CACHE_CTL_FLUSH) set by the
hardware, and then 0. The write-back finishes only while the PPE is
enabled, so v2 clears the enable bit in mtk_ppe_stop() once the PPE is
idle and before it is disabled, and waits for bit 2 to clear. That
leaves mtk_ppe_start() a cache that is off and empty, and no count in
it when unbind frees the counter table.

Tested on MT7986, with every frame engine interface taken down and
brought back up (stop and start with no reset): MIB_CACHE_CTL read 0 on
both PPEs while down, with no timeout, and 0x3 after. Turned off after
the PPE instead, it stayed at 0x6 and the wait timed out on each PPE.
It read 0x3 again after an FE reset too.

v2:
https://lore.kernel.org/r/20261216-mtk-ppe-mib-counting-v2-0-9c013ce46845@gmail.com

