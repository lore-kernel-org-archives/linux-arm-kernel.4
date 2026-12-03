Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A13606A330
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 08:24:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uKoYvDTW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXzS2vSD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8lctGH7PPy3HqPTQLhJ0u2I8hP+cUrj6LNcl6S9mcEs=; b=uKoYvDTWEBCPcZ
	EtQLdBToattZotcRYNYue1qk0YmjN8ZlIs/3m33kc/dtUmxfanIua7nnnY57xYFiFE/44Eio9oDVb
	bDAsZPC/mGQRk/H8f16rwGOjo/GX3qqo0D2k8CU2FOfdWbU/5RtzC7wXV4A3bmQ8bEchHWmX7AasF
	R1AcjYMRIcHLz+s+J2b/YXefdV5UddT/K8p1PVHpX9DDP88zvF4/8AqaubLzE0t+aVcKJFjCn4RVr
	KwgOGDvrptPY7rXt5ZWwtR3pM2lV3yk4VphJc9vz8CXTUJL04kII/kS0EjAP7PjthuwMIZGeQCqP+
	32TILq8DkMihtq4cg1Pg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ27G-0000000Dpp9-0mAn;
	Thu, 03 Dec 2026 08:24:34 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ27E-0000000Dpni-2hlk
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 08:24:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6974D45678
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 08:24:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F1D01F00927
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 08:24:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286272;
	bh=8lctGH7PPy3HqPTQLhJ0u2I8hP+cUrj6LNcl6S9mcEs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OXzS2vSD6Dp5xVNBadYEGOfjiScAsLVimMGGqQHn0hM1xLz28101bLI+BjVdGItbs
	 iqM9ALaA50AXF/Exvd4CT3e4pEQ5PQmLx1w1q16B0LK1yDGnkcEc4xvJwaGIxIdMzI
	 q0uVabgGWLbi6d2uF2HRC9TDXrKRduzrSFj+OYHomuNxkWN2VwMTN8fvONEOyAX7r7
	 tGiOSeTis5Vxt2LJGpogcOFhUgyVhmto3LnzBDjK4DR2SP9uB0C3DWnYXENeuFWUy1
	 ybQPoeiCPx2KvxgMaII6lzCorovw1Nod+E3jeJZs8x41tGqaW+OIclcyqVnLurLp10
	 Y3RuwS+J8Au2Q==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c17ef1e18cso9144039e87.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 00:24:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFvcRvsUml2XDwXzOy9kxGto3wXvKcO8qbIelIPjoJoC6hRPPTFTyd5jcW6ABbAyMGSmtVqYfyp5GRbPEztPdVl@lists.infradead.org
X-Gm-Message-State: APuU4Z/hujU53gVpeCvOExOxqw2FiDYk/OvdW8qVscPUNWdPeuZ06Aeu
	ZDET79TZ8JrCo9A/BL5NEMHeySySEnxDUmtny7o35GHeqwKtZOAZwunXLYNgbyUb1sBUcs9+BvC
	Q6NSdnhsMvpohjSr3+iMHR40G5bjqZ8Q=
X-Received: by 2002:a05:6512:318e:b0:5c1:5a83:4285 with SMTP id
 2adb3069b0e04-5c1bc89ad5emr14517579e87.60.1796286270843; Thu, 03 Dec 2026
 00:24:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125-almondplus-offload-rfc-v1-0-703175c6340c@gmail.com>
 <7252b836-e375-4550-90c9-b0e3ab7fbb6d@lunn.ch> <179564372798.5.10006827612276789857@gmail.com>
In-Reply-To: <179564372798.5.10006827612276789857@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 09:24:17 +0100
X-Gmail-Original-Message-ID: <CAD++jL=DtpyBEo0JZB7ki1xfDCHK8LAfxB7ECPQLT08Nv7zU+w@mail.gmail.com>
X-Gm-Features: Aa3M54orIWFII6VmMC299NYBuxryT_0POzcFa7CxXRYWmHPZBhQLoHy6ypn0AQ8
Message-ID: <CAD++jL=DtpyBEo0JZB7ki1xfDCHK8LAfxB7ECPQLT08Nv7zU+w@mail.gmail.com>
Subject: Re: [PATCH RFC net-next 0/7] net: cortina: CS7542 wired IPv4 hardware
 flowtable offload
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <f.fainelli@gmail.com>, Simon Horman <horms@kernel.org>, 
	Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, 
	Hans Ulli Kroll <ulli.kroll@googlemail.com>, Russell King <linux@armlinux.org.uk>, 
	Christian Marangi <ansuelsmth@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, netfilter-devel@vger.kernel.org, 
	coreteam@netfilter.org, linux-arm-kernel@lists.infradead.org, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 10:55=E2=80=AFPM Fil Dunsky <filipp.dunsky@gmail.co=
m> wrote:

> The proposed CS7542 Ethernet driver exposes two full Ethernet netdevs,
> eth1 and eth0, despite sharing the DMA engine. Those are the conduits
> for the external QCA8337.

The existing gemini driver has the same characteristics so this is an
indication that the two hardwares are actually somewhat related,
it also has the same characteristic of building up descriptors in
memory.

Yours,
Linus Walleij

