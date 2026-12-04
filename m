Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38655606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:14:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DSOOWj0M;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=qa5gm/63
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eKzf+r9zPwFfm/hNdAAfADxKBFoPZPEqlFdF7apl4PQ=; b=DSOOWj0MCbx9tlOBRsAMI1MVAf
	Jyj+SXQF4xZnEYWsTMmyap0CgM1jcoqAAUWUvXKzOM5woFJtMCRi/Ru21vIM6adjvgol+ieHmFmUe
	QuTWLe+2UpWPKbwsFy/uKhp0h0MpxA1jrGGMnBxv9nKuhZZo35Fg+AzxoAkMJoTaOVVU+vBC5Ar7y
	Oq3kHsyzmVAmCycsU2FL76KgYblC1T4cztokXGfEqnJRR3htvBFQAkxe0ZyGASnT7DPCjZppLuG0N
	98UNHRqLNqoiTxkGiDbKXgjAdnfn0DzdUCJfdwIK3B28JPR7UUFXpFaHqq/F45rzQMgzYCIS31qO1
	leuneg6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQJN-0000000HV6l-0hAT;
	Fri, 04 Dec 2026 10:14:41 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQJ6-0000000HV1h-3eph;
	Fri, 04 Dec 2026 10:14:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=eKzf+r9zPwFfm/hNdAAfADxKBFoPZPEqlFdF7apl4PQ=; b=qa5gm/63mhXoByWMNEEq/jpEqN
	N0RpcpiQdqzYTVTCRjfzgMd/Fn8Wv9n7awAmIW+R296HqrIXhBlBHlkGYeAEXH1l5+2cvM+rG7RqO
	knCfMG5tdnC8zfpgyWfz4funa7OQzolJOrzfqh0smu9lan+mTXp613i5Kq65jJPFceV7eclChZ2fq
	nnnZzP+eFANUbRACTAPVYTw4w829s8xZrrTa9uI9o44bv/ybiWBXs3bFx0cmdNBRQpeZ0AkU/4KK1
	JEmHaYL+nQ56+cnpaU72RMyf1WG5jHE2+wq7zNW3DLGu4AAjK3hWjdKQnXgNDdiLgfxommjI6iglR
	9jkTBrYg==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Lee Jones <lee@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Thomas Abraham <thomas.ab@samsung.com>,
 Doug Anderson <dianders@chromium.org>, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Jerome Brunet <jbrunet@baylibre.com>
Subject: Re: [PATCH 05/10] clk: rockchip: cpu: Allocate rate_table before registering
 notifier
Date: Fri, 04 Dec 2026 11:14:10 +0100
Message-ID: <010ICbrATgGeRZaQVEZmbA@sntech.de>
In-Reply-To: <179623822878.3767986.14190863098513127419.b4-reply@b4>
References: <20261127192620.3443537-1-lee@kernel.org>
 <20261130145138.GB90630@joneslee-mac.roam.internal>
 <179623822878.3767986.14190863098513127419.b4-reply@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_021424_949697_5143099A 
X-CRM114-Status: GOOD (  13.82  )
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jerome,

Am Mittwoch, 2. Dezember 2026, 20:03:48 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Jerome Brunet:
> On 2026-11-30 14:51:38+00:00, Lee Jones wrote:
> > On Sun, 29 Nov 2026, Heiko Stuebner wrote:
> >=20
> > > Am Freitag, 27. November 2026, 20:25:29 Mitteleurop=C3=A4ische Normal=
zeit schrieb Lee Jones:
> > >=20
> > > nothing against this patch, but it's interesting that sashiko did not
> > > notice that rockchip_clk_register_cpuclk_multi_pll() has a similar
> > > pattern?
>=20
> Those and the other pre-existing issues can addressed with followups.
> The rockchip changes are the only one that would normally go through a su=
btree.
>=20
> Heiko do you prefer to handle these 2 changes yourself ? it might be best=
 if you
> have other changes for us in this cycle. Otherwise I can pick this up dir=
ectly.

Yeah, I agree with that (follow up patches) and do plan to apply this
patch myself, as there are more clock changes pending too.


Heiko



