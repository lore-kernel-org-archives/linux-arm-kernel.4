Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDA1606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 14:34:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fXg+XHGu;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=xrjmosj8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zaoQv16XB+Twgq/JAMEs6dHy9L4GWcZ7rC3L+YfI/6Q=; b=fXg+XHGub8e/Ic
	f1UCUaUxe/ujOyyjxYk2qm2P4AZV9jVmi8TEtRW7ycz/BoHhBGGqxu1/yLfeozzR7kDaRy98+63cL
	HHgz+4SwJ0w3xLEw2AXQBdJDQRnz5MUrSdacECQEDjlNoUJL6SvmEbT+th+JA+8R+TtQTvatXRurV
	/Ks9pzh3NUBpwiruMxbUxycSX+nqgDM7R5mO9OviiZflg9lQIG5tqDceHWgo9j1Hl8U7MbxrNhKDP
	u9ihVHAUCZDc3GSbSdqhfqyTjDtQGIlLPCyqxLWyxQVGiPK9RbDei1yMWyQEsj76qFh3h7cVKyBwE
	xqsk5VCNqfCNLdn2qP+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdq50-0000000E2gt-3Bpu;
	Wed, 16 Dec 2026 14:34:07 +0000
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdq4y-0000000E2gB-196n
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 14:34:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=zaoQv16XB+Twgq/JAMEs6dHy9L4GWcZ7rC3L+YfI/6Q=; t=1797431644; x=1798641244; 
	b=xrjmosj8toPfglA0TR68RwxRv0TqCE1KZYbin3YSrp0cY9j5rEDHiMf7YUHYeefPVTLXYVDueKV
	S00DpPrqfNgrrXx1yB+1+4+GozyLG/niVWEMyGJeUFVV8HxGOs95DKr/SYBbRgik7zEzrNOA3UkYM
	YmD4B6oMdNC47mXUs8zdyefdg57t8W893AQ/MC2c5v/bn+e91WrqZSbTNlv93e6SN+j3e9l7ee+3R
	ej3VJ3f2EhgeFIZzz+7gjlmdyLqMCX4ABjY+xPlpdA/WqT0/U3r8CzIg+BHLAccYwlUtn8c/QVf4T
	eNfn++oImIizXhddNlIpB50unuKwKXIfoY/w==;
Date: Wed, 16 Dec 2026 15:32:39 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Lee Jones <lee@kernel.org>
Cc: Daniel Thompson <danielt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Helge Deller <deller@gmx.de>, Frank Li
 <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix
 Kernel Team <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>,
 Russell King <linux@armlinux.org.uk>, dri-devel@lists.freedesktop.org,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-fbdev@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 2/4] video: backlight: Add Awinic AW99703
Message-ID: <20261216153239.4107a2ef@kemnade.info>
In-Reply-To: <179681574315.43862.5332645907446183833@kernel.org>
References: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info>
	<20261202-bl-aw99703-upstr-v2-2-cc41570c0404@kemnade.info>
	<179681574315.43862.5332645907446183833@kernel.org>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_063404_314559_C5C47824 
X-CRM114-Status: UNSURE (   8.81  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 13:20:50 +0000
Lee Jones <lee@kernel.org> wrote:

> --- checkpatch.pl (1 issue) ---
> Line 497: WARNING: DT compatible string "awinic,aw99703" appears un-documented -- check ./Documentation/devicetree/bindings/
> ----------------------------------
> 
hmm, it is defined in patch 1. I cannot reproduce it. Did something on your
end mess up with the parallel submission of two drivers for the same chip?

In general before doing anything else, do your review comments indicate that
you are fine with having two separate drivers for AW99703/6? Looking at the
diffstat for adding AW99703 support to the AW99706 deos not look like much
similarity.
No strong preference on my side. But I do not want to continue into a dead
road.

Regards,
Andreas

