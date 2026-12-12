Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA9B6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 00:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Tqxn9Vhg;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ux4YywCG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=V6EylDs3jOF3MyJ4fBtJrHvTl4ITtzUN6YrJgDa1zgo=; b=Tqxn9VhgMgg0Fr
	bsclE9G5RVcIFCOaKAekGpG82craOctvBtMP0ooQxtcH1eQIZbPoIeOiiWQrWxSaxatQW1middVac
	WYgZtDhlEvF7fzUc1IZEyGqYivcBoToqbUnBV91V5w7Gu54mclllXgg78FkzMOG3RoBtvqr7AVav/
	Vmw8bBZvqrmPKRC0yTN3yN0ilzlJvQZq+3wLl6sBxDfGEi3FixHiu1sWUayycaufA8t8fTc/EAVLp
	/JevS/p0XAj9GpaSCCEWhyu/ezWcw7vgWeKSPdVUiWz3imbxejWQYyoGIcq5E8vnHQxNMG6cT0pun
	OIgJiG/GhRH9yEKNHx5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcAzJ-00000002FWn-3XUT;
	Sat, 12 Dec 2026 00:29:21 +0000
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcAzF-00000002FV9-1t1u
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 00:29:18 +0000
Received: by mail-pl1-x62f.google.com with SMTP id d9443c01a7336-2f11330e550so8567745ad.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 16:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797035357; x=1797640157; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V6EylDs3jOF3MyJ4fBtJrHvTl4ITtzUN6YrJgDa1zgo=;
        b=Ux4YywCGLQ3rv5P/56TzYFsqDhtPHHOosMIC9f48ZQxdS/hORoYuJnn1ZHEw5vZT/v
         +uoMZm2D+1kjJEGFOZJWeJUBTux77t12wCIPVOpVBLz8ns6fgrZkaSSAYyrMuNLl3VMg
         1zCw7jeftNmSwoQ9E1HXlkXLhkbMN7S72/jlyv4CyYI5X+zSardYwaI02mcObmHrwuQ9
         104dCF3jsCeqTeNWX7c/D6IXu5bnoLRZZC4730yKZbyvI7nb8+1OAlGetGYlv/+mGX5Q
         2u/NHOrklX6WeUHsWlZut+l3YOeJTAdQYIS0Yr2LT8fihwLx9Q0iFFoUhE2gnxLrWusM
         Ru5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797035357; x=1797640157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V6EylDs3jOF3MyJ4fBtJrHvTl4ITtzUN6YrJgDa1zgo=;
        b=jdKLY3n57N38GIUUyy2wQKar9PTdud5OnFDo073vTM+62U9+xkujjQIKR1kIH9Nn3m
         U5Dv5HzsLMxc6QWtEGRVCgnuWGTsaej1EdXOPZWAVMrHds13yJYGro7CpdWtODpKhgnA
         5XHCCqFepA/bY6n8uTGbq1qbfy0vGXCGBvRO8NYD6teKyV37AHPUPWOiSsHM+axSqqU4
         aMThAhlqj/KKtMYufz1wPYL2S0jIw2mCtua8MbZ74clOG+t2MdfqdKpPVekwIHJM+Gst
         7qTzdsjvkHSYHXKj/8zm1c5DNdJ1x4Dg0biweY1ZFZk1MgDRXki7MnhPlnfSZ+xPqOhe
         osgA==
X-Forwarded-Encrypted: i=1; AL+hErHceOTv6tNAo4f68ncPAIedrC6hqAduhcdgqujezbNUuAbah0CxFiHWZAI7/jCpo/AtFaX7KtBEJZYhHgc22gCk@lists.infradead.org
X-Gm-Message-State: AB4q+uEUt/7rGUwC+L1OEk69HRclUT+qD+lNIzT9TTIfont7/TxVoRS0
	7J3IHlCYC3M+pQJDcTL1Kq9JYCjhHP5RTAIMfVNo0Wc03MLhtjhXuvHTo7vt+ohhtg==
X-Gm-Gg: AZFdTZd1tKSQ65LdbgJKhb9WBXECO2dIGVj3R7YfLv0U2qNN+rFz0EZl03QAzNMy3Yc
	U3ws+L3zTQePRUPzUVY8T4WxbJLAVyzmp1HpVpjSIPlYdC4EokvLSnW6P49kvLLRo+qWwSi3yxW
	ycLl4E5L91KreyMw0H+p8F4cnH3swS/Ci+3swbHpDNV2FI4crBugEJyF48y5iIE+fOUPjKPbLe0
	RZrKkbU79jbPDDimtl9lpgfexGVqPlsFkD2mRzVDyf+3U6j7in7VqExWo1qSLyntsBLaJVujUhv
	a2niW0cOPVas0wQju5X1BAxbthsuPzNToesnErn4vMf2J/d05/axFB1EtBEfc42Tpz1BVhOPvB+
	hBpnT37JuNJAIG2XW+yxzO+TJKjdD+kMVGR1T6xWtol6Ruky06h8wa+gKpoDf+mi3zUOihmZ/zV
	Eg4qRi2GtpQe+vFbBzug5KoYJevvr9In5OzhGkplukjFPwUlKiTEZQTWMkPwvguU481RguYkVE/
	bFzRIYnAkg3T2m+p5ajtJ1IAwZrRMKi7yHfSj148PtF5wIMJ3juVGc7+W0+30DVrRR7YG/JD1K7
	s1sOJR9GHwaXLe+RWRHbO8Kw871wd89cC+AX0IBGp355iTj/7c9L/iF46Lj8iwe3G8fmVDGZ4VV
	WL3fo1+IAsQgwFvj43nM=
X-Received: by 2002:a17:903:2ca:b0:2e4:adb3:c776 with SMTP id d9443c01a7336-2f49f59a5ffmr2545565ad.24.1797035356526;
        Fri, 11 Dec 2026 16:29:16 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm28102965ad.31.2026.12.11.16.29.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:29:15 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>
Subject: [PATCH net-next v3 1/2] dt-bindings: net: altr,socfpga-stmmac: add altr,f2h-ptp-aux-trig
Date: Sat, 12 Dec 2026 07:29:03 +0700
Message-ID: <4c662383153b4c2a9045a70d50da90ea60f55743.1797033254.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797033254.git.jjc@jclark.com>
References: <cover.1797033254.git.jjc@jclark.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_162917_515364_915BA035 
X-CRM114-Status: GOOD (  12.21  )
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Agilex 5, the trigger input that an EMAC uses for external
timestamps, auxiliary snapshot trigger input 1, comes either from an
HPS pin or from the FPGA fabric. The ppstrig_sel bit of the EMAC's tsn
register in the System Manager selects which. Which one is right
depends on the board's FPGA design. On the Terasic DE25-Nano, the
trigger can only come from the FPGA.

Add a boolean property for an EMAC whose trigger input 1 is driven by
the FPGA design. As the FPGA design is often loaded at run time, the
property will usually be set by the overlay that goes with the design,
which has to be applied before the EMAC is probed.

Signed-off-by: James Clark <jjc@jclark.com>
---
 .../devicetree/bindings/net/altr,socfpga-stmmac.yaml   | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml b/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml
index a6ffd7b98c1d..83128d962604 100644
--- a/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml
+++ b/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml
@@ -133,6 +133,14 @@ properties:
       Should be the phandle to the emac splitter soft IP node if DWMAC
       controller is connected an emac splitter.
 
+  altr,f2h-ptp-aux-trig:
+    type: boolean
+    description:
+      If present, indicates that the FPGA design drives auxiliary snapshot
+      trigger input 1 of the EMAC (ptp_aux_ts_trig_i[1], used for external
+      timestamps). Otherwise, the input is taken from the HPS I/O pin
+      multiplexer.
+
   altr,f2h_ptp_ref_clk:
     $ref: /schemas/types.yaml#/definitions/phandle
     description:
@@ -201,6 +209,8 @@ allOf:
         interrupt-names:
           maxItems: 1
 
+        altr,f2h-ptp-aux-trig: false
+
         dma-coherent: false
 
 unevaluatedProperties: false
-- 
2.56.1


