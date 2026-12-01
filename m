Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172F9606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 12:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ks2qiPqd;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=p0rZ0X1F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=61UpztRgpoe/BGZz3x+2WtMBhKApkMaNQdAx4keqekw=; b=ks2qiPqdXDgbv8qRnnkhHCKOIN
	k2Z2Kb1KnJvvhoDtikOVw38aVA244yIFcOs7vX4fFfWat9nRlKy9R24+N0MoYnEVD9mKj2m+/xahh
	L1rikhuHwqeBSVNemPnBkOOn2fp0Qf05ZI5HKc88up5imNUThs/23FLhFrGmPH3vVokBXVScHOpkf
	CmbqZo2mO/5mmC1Cq3Ot7IPvCyInT8su1eGQ9yOUxKq0NZVMaugG88Tku2IdyyBfys9gLxwKXn18C
	3+Z5QG2F1yALI++iyl/2MOtzWuFrAglgFmZwVUqKRhHC+ldUZq50cRUEIbh1c7GbLzp6DwUPavu90
	T+nY9Nfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMkC-00000007jLI-1zdE;
	Tue, 01 Dec 2026 12:14:00 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMk7-00000007jKI-1U0Z;
	Tue, 01 Dec 2026 12:13:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=61UpztRgpoe/BGZz3x+2WtMBhKApkMaNQdAx4keqekw=; b=p0rZ0X1FTatp8Bz20xIw7+Wk4b
	v4jmVo5dRewPcLPmKbLT+ceWZW6nGVaD3ggklsOqo7+O8LWBvZvbZ/6f5Eh1Srd4ejllXKrFolrb9
	tWdO8h8J5CCb+gF2J4xMxw23BYDe/m5vz0cQw7QoII7nkpXvWnVpboMDQ2HRbepgVvKJmlQrlEtd6
	Pa/g123pj3UApaiavA5fLNnZAWqdrk0GdazAjddht6c/iPdLQ+w/Q2BICdpYDfTuJqyQfBuSEYSIh
	Mpw8bBWL9v/ujdcTPzKUn4HAHWgvjWZPnsdUw17LmXrm9ISB5eflH1f15AQ+UJWHBd8RWPlgjl8sm
	SPwH4A4w==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Linus Walleij <linusw@kernel.org>, Ye Zhang <ye.zhang@rock-chips.com>,
 linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
 Anton Protopopov <a.s.protopopov@gmail.com>
Cc: Anton Protopopov <a.s.protopopov@gmail.com>,
 Bjorn Helgaas <bhelgaas@google.com>
Subject: Re: [PATCH] pinctrl: rockchip: Check the error of the pmu syscon lookup
Date: Tue, 01 Dec 2026 13:13:46 +0100
Message-ID: <wdRXf87OSnWP0lH-2JSgAw@sntech.de>
In-Reply-To: <20261201113351.342509-1-a.s.protopopov@gmail.com>
References: <20261201113351.342509-1-a.s.protopopov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_041357_788928_F81CC3A6 
X-CRM114-Status: GOOD (  12.41  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Dienstag, 1. Dezember 2026, 12:33:49 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Anton Protopopov:
> The syscon_regmap_lookup_by_phandle_optional() function returns NULL
> only when the property is missing (-ENODEV). On other errors it
> returns an error pointer. Before commit dbd2317d7b9f ("pinctrl:
> rockchip: Add rk3506 pinctrl support") the probe returned the error
> of the "rockchip,pmu" lookup. Now it stores the error pointer in
> info->regmap_pmu. The pin configuration code then uses an error
> pointer as a regmap, which leads to an oops.
>=20
> The lookup may fail with a correct device tree too: it returns
> -EPROBE_DEFER when the hwspinlock of the syscon or the driver which
> registers its regmap is not probed yet. Return the error from the
> probe, so that it is retried.
>=20
> Fixes: dbd2317d7b9f ("pinctrl: rockchip: Add rk3506 pinctrl support")
> Suggested-by: Bjorn Helgaas <bhelgaas@google.com>
> Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>

Looked up the behaviour of syscon_regmap_lookup_by_phandle_optional(),
so for the change itself:

Reviewed-by: Heiko Stuebner <heiko@sntech.de>


(had a bit of fun, remembering that the 2nd syscon handling was removed
by commit 9884c330dd80 ("pinctrl: rockchip: Fix RK3506 pinctrl support") )

Thanks
Heiko



