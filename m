Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF92606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 19:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3XvdR7O6;
	dkim=pass (2048-bit key, unprotected) header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=UmLp6f4V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:
	Subject:Cc:To:From:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=h/3p8s0WVcn8LiHqgWfQVhGJgveDA8N8Fhy795tKIXo=; b=3XvdR7O6PghcJd
	vNPKtv/k7StN+EAGhkqk4dHS90GcO79CaFCFhO4792JGdDOxKR919dJvLx5BYKGg1MMLgFmr++Kgo
	Hln/tBBj17ihpCj2ZonoOLOyEfqOY3AJ2ALXwkhkkB//tbmWZb26d/liK+V6GwtOLS88mocmy/LpO
	rog/v3EkplSenAB8ExvgFOmK90nQjBRZe47rfg5Clv+/quVrMy+M7o5y2fZGHK1qqKU1wrF1qsv1/
	OuRO2invmZuo+6dWUWCic03oQjYdmIKTo7sTlDWCeoHmCt+tx7Od2yaYg3+9RTqbyOmTXbZmQwbXj
	sg/46Nz2wDuNToEIAGhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdC1O-00000008lHs-2fYc;
	Mon, 14 Dec 2026 19:47:42 +0000
Received: from out-179.mta0.migadu.com ([2001:41d0:1004:224b::b3] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdC1L-00000008lGF-1Soi
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 19:47:41 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=yUPZX59CrCirXHP8f46KuEYAn9TevtslRFMBBAnoHtE=;
 c=simple/simple; d=cknow-tech.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797277655; v=1; x=1797882455;
 b=UmLp6f4VKOwahcJJT8W3JwBvDLGpWKivyVPcQwUA/trfPx7jKM9DjB05/NwsQmqSPogLPkj1
 U23sLAsgNF1ITlvBtIgfoDL4NYHiCW/HJ4Dn8zbLwgKRzjbdX5vuqzk5ehpK6KcwKxyT/CvBXhk
 uuAi9ovSZstGKDGhC0O7b97VVMchAkatPY/tI2pF4cVEOob5kEjO8KgwRjxxPe/o4cfVKGrAipn
 bGL3sAQk7CuSy8XQKcQOkXMn6dDbG2j5+h8dvcSKo2q1+M959hHxhIkP6Hi9HeFvk8L7EHCLl6C
 mnxdIgXGx9i9BV7k4drwLm0EGny6nbnWz5jPCsWNnX6xw==
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id c3e898e8d6c7fdf0;
	Mon, 14 Dec 2026 19:47:35 +0000
X-Mizu-Trace-ID: c3e898e8d6c7fdf0
X-Migadu-Flow: FLOW_OUT
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 20:47:34 +0100
Message-Id: <DNKPR895VXSY.OZ56X063RRXG@cknow-tech.com>
From: "Diederik de Haas" <diederik@cknow-tech.com>
To: "Diederik de Haas" <diederik@cknow-tech.com>, "Sebastian Reichel"
 <sebastian.reichel@collabora.com>, "Heiko Stuebner" <heiko@sntech.de>,
 "Andi Shyti" <andi.shyti@kernel.org>, "Wolfram Sang" <wsa@kernel.org>,
 "Jensen Huang" <jensenhuang@friendlyarm.com>
Cc: <linux-arm-kernel@lists.infradead.org>,
 <linux-rockchip@lists.infradead.org>, <linux-i2c@vger.kernel.org>,
 <kernel@collabora.com>, <stable@vger.kernel.org>
Subject: Re: [PATCH] i2c: rk3x: Do not sleep in atomic polling transfers
X-Mailer: aerc 0.22.1-1-g4d019fac5ade
References: <20261127-rk3x-atomic-transfer-fix-v1-1-076c94c07241@collabora.com> <DNIXRTR4BDSR.344V9OALZJE4H@cknow-tech.com> <DNJ0G775RIOA.PP5RT6YN33XB@cknow-tech.com> <DNKPJIU2W7IB.188WHHJWDJE88@cknow-tech.com>
In-Reply-To: <DNKPJIU2W7IB.188WHHJWDJE88@cknow-tech.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_114739_853647_890FF079 
X-CRM114-Status: GOOD (  10.26  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 14, 2026 at 8:37 PM CET, Diederik de Haas wrote:
> In the REGRESSION thread, I explicitly mentioned that I did NOT have UEFI
> enabled on my NanoPi-R5S. On IRC I posted the following:
>
>   On my NanoPi-R5S I see in dmesg ``efi: UEFI not found.`` and ``EFI serv=
ices
>   will not be available.``. But on my NanoPC-T6 Plus dmesg has these: ``e=
fi:
>   EFI v2.11 by Das U-Boot``, ``efi: RTPROP=3D0xecb99040 SMBIOS 3.0=3D0xed=
f69000
>   INITRD=3D0xecb6c040 RNG=3D0xecb6b040 MEMRESERVE=3D0xecb6a040``, ``Remap=
ping and
>   enabling EFI services.`` and ``efivars: Registered efivars operations``
>
> But when I just tested that 7.4-rc7 kernel on my NanoPi-R5S, poweroff did
> NOT work ... and now I do have EFI services enabled ?!?
> I did NOT change my bootloader, so it's a mystery to me how this can happ=
en.
>
> In any case, this makes my testing unreliable and this patch alone is NOT
> sufficient to fix the poweroff problem since commit 128115b520c6.=20
>
> Sorry for the noise.

I just did ``journalctl -k --grep "EFI" -b N`` where N was 0 till -9:
NanoPC-T6 Plus: 6x EFI, 4x no EFI
NanoPi-R5S: 4x EFI (last 4 boots with 7.4-rc7), 6x no EFI

So yeah, unreliable.

