Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B00A5606A688
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 13:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cbzyc4YO;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FWC7fp/j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fJ/Vu9p1LdryT4UXmPv77b1LveIocnBdRIhNwoWel2A=; b=cbzyc4YOO3HQUb
	MF2cnDOwHvtCcQPMsB9EKQsW+rixIjh2PvABEIhgmDRp5IQNQyjl1u0M4v4J0Hl7o9jdYpSjn3XuT
	7uFbp0LxFKyEgEWErG7SpDa/SoUNhVE0v0Lj0qjBUxuhQ2j7/dZGe+N3qfTF+2omCN4W6dCLwK+RP
	UoB8Kh2KWGlsLbVOLkBTrQn3/CalA54wlcVLNV52EU2CcrpJPewsVwHxHs4/avbsn/YV8urx7tMRY
	wuzwMnl/OyrTDzX2wNhdIzyAelCP5n7BWOUrXBDGVYnhPDAVqfGcPQG7phf+0JSn9CxvH3FT3FVLj
	bKzC9auMdhtQCuWW0+TA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdp5b-0000000DsN8-2DHu;
	Wed, 16 Dec 2026 13:30:39 +0000
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdp5X-0000000DsMR-2DQL
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 13:30:38 +0000
Received: by mail-pl1-x635.google.com with SMTP id d9443c01a7336-2f0621eec70so17313435ad.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 05:30:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797427834; x=1798032634; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fJ/Vu9p1LdryT4UXmPv77b1LveIocnBdRIhNwoWel2A=;
        b=FWC7fp/jr6/ygswkJXZXH1ePpkDR69mSO6rGFZUm41m2lPNbRzaw9w5g1SdSSNWjV/
         VTUfSDp4NbtKZs5TP8HVn+F1nu/8MUD0uki0fne+rYpN+rBYiw8Hs6RLoXbTwwBnDff3
         2XN7t2Tqriao8dsVSo+6zIVm1x6ib1CM8485xedkAzUOmF7vwHhGDCtOkbyseliYDot3
         n17fCKaXI6WNQIwYQV6oDA2iveYdV5HfMpJNqsIGz1wSHDNe7lK3UPSPS/kFfP/lZ+uW
         1qLHMqU7CUkZWmk7jrS6kMN9czJdRnSdGvQB7a/1YZX0kNcIXVSx+iK6VkXBY20xetBT
         wtMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427834; x=1798032634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fJ/Vu9p1LdryT4UXmPv77b1LveIocnBdRIhNwoWel2A=;
        b=gCRMiL7MFnjJkyosLemj746Ar5mIrhtRjwQ/XvKvBRT6t5gXBaVwZgykW8ySuJV2mX
         L6kvMRSmYuUxD3+2Vx0CJ/u/qcNx570H6OJLw2Ymlibb9kxtqFAq41ixvoVESnMTy9bh
         wi19Je/rC31IA49V0vg0SoYd7Kh5ASf5rvNe5PURu/Yamf/WivDQxYXF/3Y8FxDsCXIO
         JikeH6heKmuSLaQU94s9iVBALU0bSKQWCvHM9E+QXVdqOKSV4cp6fBPAfvv3aGHGeuN1
         xKXLgmPAatbc0ZCpVa07n9dhxMK2iJl5PLEZKy/yRsy2PHJXRtelaK8QtVScaPwehSp7
         WqKA==
X-Forwarded-Encrypted: i=1; AL+hErE1dg9BPxghw4+vEWKokkYwy/dHt0GHEF/zAVChYb+rKsxZ48F3N6EN76Fk2zzgf6yI6+UpxP6za6ma+tnqN5a2@lists.infradead.org
X-Gm-Message-State: AB4q+uEpkWkqztSD/ZJXyPQIoKqOhR+GnR1aNf5kaQ0wSL3M3toQGDln
	qXzJMzPVtNCxV15NTNWr1AXfja7UxwB3f4UEdiC645UJ147D9X94a5t4qczUHp0xyEloVOJ0piC
	/l137Ca/Ufhg=
X-Gm-Gg: AZFdTZcp6s3GZCuU333oGKtaF//6iF+zcyM+O5+6WVAeYSM5ThLeCS7JXxnJ9KkQlbb
	fmZBOUC0o+wWDH1jJbC20qr/TOlNUSMZ7rxRHFxKUmROszE+9Jok2u0KDKBaTwNy2xFv2u82/XK
	Ch2eGgb0hA6j1z9E1xiQB8xXun/CzvLqg2+JXGPhRvocfEqlmO2PfM+ZpdaP45hjtwxkx28v7i9
	a/b4Z7CkVZgAGh47lD9RoFBwBJys/sEZM6m6fD0sDyv80uy1bmeDnB/3jlGjFdWj11e41bWTUfm
	oCRtvL4I3j6mwA9ZStf3lkYE41UtoJkxIVKmHG6pTI30hrGK0ro5TXkokd8LY7EaJsKdNdMJIJj
	84IMjUGHisfAsv3vJ2fNSg/oKw/u8gUt5LPjgI20W4qJ9+UDGBF1nExqKfFq3lqPU+vGkb4byhB
	rddt7ca48x/+G8JRoC1tas+zLf8hW61TxjAAR92mG/vKftw4/aKvI0Z9QHijJVbO5fFrTEJdjHT
	xG8G4gaStju95SwC75RdHOHKG8He2e7LBQfKEGnhywJRmTaeCBjwQX42dMx2GNuQKsBLUGZos3J
	O4gxQvbgFFvyxTfG7ocKGBy+iDeG2uPkGACax8aGkv0S9urbDB+mZsDE6tamd2Xy/RKIWnlH/Kp
	3H2aD20NKylCWmUzcuYHxYoX/+ghcusBBiC0ySgC0
X-Received: by 2002:a17:902:c94f:b0:2ef:da10:bea3 with SMTP id d9443c01a7336-2f51ff5c44fmr27412515ad.11.1797427833993;
        Wed, 16 Dec 2026 05:30:33 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a58521sm46737425ad.36.2026.12.16.05.30.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:30:32 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	richardcochran@gmail.com,
	dinguyen@kernel.org,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	muhammad.nazim.amirul.nazle.asmade@altera.com
Subject: Re: [PATCH net-next] net: stmmac: dwmac-socfpga: fix FPGA PTP clock select on Arria 10 and later
Date: Wed, 16 Dec 2026 20:30:26 +0700
Message-ID: <20261216133026.1425597-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179742360103.3136.12560598498853229820@kernel.org>
References: <20261213131847.1084001-1-jjc@jclark.com> <179742360103.3136.12560598498853229820@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_053035_615673_FDF2D8BF 
X-CRM114-Status: GOOD (  26.32  )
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [Severity: Medium]
> ptp_clk_sel switches the PTP reference clock for all three EMACs. What
> happens when only some of the enabled EMACs have altr,f2h_ptp_ref_clk in
> the DT?
>
> In socfpga_gen10_set_phy_mode(), the write depends only on this EMAC's
> property, and the bit is never cleared. So an EMAC without the property
> still gets moved to the FPGA clock.
...
> Could a sibling EMAC that has already probed, with its timestamp counter
> running, have its reference clock switched with no reset and no
> re-programming?
>
> The rule that "the property belongs on every enabled EMAC" is only in the
> commit message. The binding doesn't state it. The driver doesn't check it
> or warn when EMACs on the same System Manager disagree.
>
> Would it make sense to check this, or at least warn when the instances
> don't match?

In hardware, ptp_clk_sel is a single mux bit shared by all three EMACs,
so one EMAC cannot use the FPGA PTP clock while another uses the Clock
Manager clock. A DT that sets altr,f2h_ptp_ref_clk on only some enabled
EMACs is asking for something the hardware cannot do.

With a consistent DT where every enabled EMAC has the property, a
running sibling cannot have its clock switched underneath it: the first
EMAC to probe (or resume) sets ptp_clk_sel while in reset, and
subsequent EMACs call regmap_set_bits(), which does not write the
register when the bit is already set.

Because dwmac-socfpga is a per-EMAC platform driver, checking sibling
nodes for consistency would require walking the DT for other enabled
EMAC nodes sharing the same altr,sysmgr-syscon phandle (or maintaining
global state across probes, which still depends on probe order). It does
not seem to me a good idea for the driver to do this.

> [Severity: Low]
> The binding in
> Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml describes
> this property as a phandle to the clock:
>
>   altr,f2h_ptp_ref_clk:
>     $ref: /schemas/types.yaml#/definitions/phandle
>     description:
>       Phandle to Precision Time Protocol reference clock. This clock is
>       common to gmac instances and defaults to osc1.
>
> However, socfpga_dwmac_parse_data() reads it only as a boolean and
> ignores the clock it points to:
...
> Should the binding be updated to describe how the driver uses this
> property?

Yes, the binding should be updated, but that is a pre-existing bug and
is separate from this patch.

The driver has always interpreted altr,f2h_ptp_ref_clk as a boolean flag
via of_property_read_bool(), while taking the clock rate from ptp_ref
(which the binding already describes as being used to program the
Timestamp Addend Register). The phandle type in the binding was
introduced when it was converted to YAML, and does not match how the
driver has ever used the property.

This patch only fixes how the driver implements that flag on Arria 10
and later (writing ptp_clk_sel in emac_global instead of bit 8 of the
per-EMAC register). Correcting the binding schema is a separate issue
that belongs in its own patch.

James

