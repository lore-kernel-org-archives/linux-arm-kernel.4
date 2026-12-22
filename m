Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3016606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 09:00:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d6kXv8Oq;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=Vxr/qW39
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AQBcJGusWw8pm5DlorClRGN4aAyqXyMgDkzE0gbntww=; b=d6kXv8OqHwQR8l3kT3Urvuizv0
	AzRpOkW0okm+hJL5+6zPdPTvANQbOSRzn/c+hRmP9fZuT6k9kr8zHb0dYu32keame6YiztkJkbGbb
	bCTkMmIIgsyw3CbxgMz37N1fmhxcuPPfQDgH9tIJbQGg0FNSUSrewUMB/4M/HiyRUCqZAa9/9XEyJ
	EECC7TbxU/WHfWtrmTerRZsZTiJwqG22Xkd5ZH43IGEU10hCT9HiBAoz3yRPwEcHkEXo2f0ajbqWr
	em3gYpZ6dBrf4Zbs+fyDWes+FZtbiLit5nGD0rHWQ4/hcajYedPsu8j1dEWOlquFXnIra1rfNtcSk
	le1RFydg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvjf-0000000AAnE-44C5;
	Tue, 22 Dec 2026 09:00:43 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvje-0000000AAmh-0BHH;
	Tue, 22 Dec 2026 09:00:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=AQBcJGusWw8pm5DlorClRGN4aAyqXyMgDkzE0gbntww=; b=Vxr/qW39XUyvVteqzulRoQFbjd
	EmcvuuQSGj4up5nvhJE4eN7UEQUrXc31Jggq7v0xS9arq+zBkfAsQsucVaBokpoiM4S4+jqn44D5J
	k+C6q1/HhyUDty2AiTF568XJE4/7dm4mPGQl+k9UKy7jfSN1cDq8UOPbJdS3jhcAtQ5Gief5QVGeK
	O/x09pagwT6St7948yJwCvr+/bWlmsHA0ZuFq81QjQ0QIE3bvuqQivARqbRy+/rFt7MezoORoYDPa
	oXUQfiFR8VJNfVNuKJlUoybQ3waRodetxIaNlj6Pm1i/kA8mT0RZe+qCiioUndqdA6aiQ/ukNzcEn
	JZm4VaoA==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: joro@8bytes.org, will@kernel.org, Jiaxing Hu <gahing@gahingwoo.com>
Cc: robin.murphy@arm.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, iommu@lists.linux.dev, devicetree@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: iommu: rockchip: describe the RK3576 NPU MMU
Date: Tue, 22 Dec 2026 10:00:39 +0100
Message-ID: <x6vCvcDSQ-2zSe1plZxVHg@sntech.de>
In-Reply-To: <20261222041731.2543354-1-gahing@gahingwoo.com>
References: <20261222041731.2543354-1-gahing@gahingwoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_010042_082531_E020CAA9 
X-CRM114-Status: UNSURE (   6.82  )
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Dienstag, 22. Dezember 2026, 05:17:31 Mitteleurop=C3=A4ische Normalzeit =
schrieb Jiaxing Hu:
> The RK3576 NPU IOMMU is compatible with rk3568-iommu but needs four
> clocks: aclk, iface and the two CBUF clocks. Without any one of them the
> IOMMU reset fails and the NPU does not probe.
>=20
> Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
> Acked-by: Conor Dooley <conor.dooley@microchip.com>

Reviewed-by: Heiko Stuebner <heiko@sntech.de>




