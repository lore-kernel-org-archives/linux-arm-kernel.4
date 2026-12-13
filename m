Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AF71606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 15:53:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0JlOML01;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9wrUXhk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=37GxcuQTEBx/uxb3y3H0Ur60Ab1GyXO3M2XWnIFHKyk=; b=0JlOML011KptBG+ts/6aHbYs0i
	FogLAylnie0WcV0h21sWXPEKjRvNumYVYSiItSiRyTNSYxkQWTwQje907WrjfeYxEUPuzgWj6cdYb
	bbYhid7dLNWjlUssDAP93lsa/LvWtvkY0CQ+bTUk+vpMWW1iirokAdCua2zTSO0Kx7UJnrwZ0ZB/3
	qZgQyxHQGdeZijyEC9l26V1pWOcXdEQ2OVVMTDtypd1l/n0srgq+EkvViYmDahAxQbg54BcmPteBd
	I+C2MqE6svUOSn17WUrvt0+bmIXljYmTEuWndxQTsDh4yEuzBEOKA1NDBkaQ7IsgNf/rNh1RA4FqW
	kZOcV1dQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xclsb-00000005G1m-1reJ;
	Sun, 13 Dec 2026 15:52:53 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xclsZ-00000005G1V-3zPa
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 15:52:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ABB58413DA
	for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 15:52:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92FFE1F01566
	for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 15:52:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177171;
	bh=37GxcuQTEBx/uxb3y3H0Ur60Ab1GyXO3M2XWnIFHKyk=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=E9wrUXhk1i544EbgBi0KyMmvHsKFDadCaMe6pIPm859/uYi2Gz2C4PH5fF/U2rsWL
	 n6H/5wBDysZGhD/LE13fmuFjM6pHfvNXSbQ75lK4PwZh/SEf9j2cZO+tHC5hQEDnZM
	 MjbG9fveQoihEDNAGR7Oa2C0rl34u+84eNKYjBOhwtqqPiL2l9xm6LIdZySiXTBN0Q
	 4Owb/UrcP2ycTsYaNEReBQdO9+WGQ2+bo1OFU+EJxitAOBYGYEAPkrVs7Ul+SzJR6J
	 YkUL2g9BoWTtM9nvjUKMI+DwoeMW5sM3OK7vgM8l3FMivXNZ2KRBF1JcGFczeZKlMq
	 aUWYJZmUc+Jeg==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso2832157e87.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 07:52:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGEvgjbHPNvfHRJnD4hfDvoCdQro3zfNIH0207586vklqSUobt0YgtcMpC+mLai4AY0FHnF0LtC/FmphY/wLUQ/@lists.infradead.org
X-Gm-Message-State: AB4q+uERtup2vazCwyBf/UHQMX5SKRV0l+ojFFp3DDvAqqCzrxlDbMTR
	xWDCQlXrodAVmEyrcZEezBSuLYb3LfTP7bhWJ7R4mgrKdRiC5mC0EJ1OlyZybhiBI5ZmX/iLhC4
	JMt3UTIvCGc3If0hQfTil0nN+clCVU+0=
X-Received: by 2002:a05:6512:1085:b0:5c3:a0b8:a679 with SMTP id
 2adb3069b0e04-5c51897d1c9mr834671e87.52.1797177169987; Sun, 13 Dec 2026
 07:52:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213112607.477267-1-wens@kernel.org> <179716155522.3294.6822873796231973674@kernel.org>
In-Reply-To: <179716155522.3294.6822873796231973674@kernel.org>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Sun, 13 Dec 2026 23:52:36 +0800
X-Gmail-Original-Message-ID: <CAGb2v65JxJjHveF_tjRwWyEDuz_oQ-B9zE4uFDTn4zcJ3LNnfw@mail.gmail.com>
X-Gm-Features: Aa3M54qBmUclKFb77gvM4hkCEfH8Wbw-YQgKWqWPkURFzwjvatRPyy63c6uuQkA
Message-ID: <CAGb2v65JxJjHveF_tjRwWyEDuz_oQ-B9zE4uFDTn4zcJ3LNnfw@mail.gmail.com>
Subject: Re: [PATCH net v2 0/2] net: stmmac: Align DMA buffer sizes to 16 bytes
To: netdev-bot+sinfo@kernel.org
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Arun Iyengar <aiyengar1990@gmail.com>, 
	David Laight <david.laight.linux@gmail.com>, James Hilliard <james.hilliard1@gmail.com>, 
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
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
Reply-To: wens@kernel.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 7:32=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote=
:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

Hi,

Both issues were reproduced at runtime on real hardware, with silent
payload corruption (and uninitialized page-pool bytes leaked into
received packets) passing through hardware RX checksum offload with no
kernel messages:

1. Patch 1 (BUF_SIZE_2KiB =3D 2048, unaligned RBS1 =3D 2047 and broken
   ring-mode RBS2 with RDES3 =3D 0), on unpatched next-20261211
   (b9e6e52465c9):

   - Initially inspired by Arun Iyengar's report on an Allwinner H616
     (Orange Pi Zero 2, dwmac-sun8i, 32-bit DMA, chain mode) [1], where
     programming RDES1 =3D 2047 only filled 2044 B per RX descriptor and
     caused a 2045 B frame (w/ FCS) to spill into a second descriptor.
     We reproduced this directly at MTU 2030 on an Orange Pi Zero 2:
     descriptors_status shows RDES1 =3D 0x10007ff (RBS1 =3D 2047), frames
     of 2042..2044 B (w/ FCS) are received intact (5/5 each), while
     2045..2047 B frames (all <=3D programmed RBS1) are dropped (0/15,
     ethtool -S rx_length +15).

   - On Rockchip RK3328 (ROCK Pi E, DWMAC1000 v3.50a, 64-bit DMA, ring
     mode), descriptors_status shows RDES1 =3D 0x80000fff (RBS1 =3D 2047,
     RBS2 =3D 1) with RDES3 =3D 0x0 at MTU 2022, and RDES1 =3D 0x803fffff
     (RBS1 =3D 2047, RBS2 =3D 2047) with RDES3 =3D 0x0 at MTU 2030.
     At MTU 2030, sending a 2002-byte IPv4 UDP payload (2044 B Ethernet
     + 4 B FCS =3D 2048 B) results in silent payload corruption delivered
     to userspace (3/3 packets):
       expected tail (UDP offsets 1994..2001): 9c9d9e9f a0a1a2a3
       received tail (UDP offsets 1994..2001): 9c9d9e9f 00000000
     RK3328's 64-bit DMA truncated RBS1 =3D 2047 down to 2040 B (0x7f8),
     wrote bytes 2040..2047 (the last 4 payload bytes + FCS) to
     RDES3 =3D 0x0, and stmmac_rx() delivered the unwritten zero bytes at
     RDES2[2040..2043] with CHECKSUM_UNNECESSARY and zero errors in
     dmesg or ethtool -S.

2. Patch 2 (BUF_SIZE_8KiB =3D 8188, only 4-byte aligned):

   - On Rockchip RK3568 (ROCK 3A, DWMAC4/5 v5.10a, 64-bit DMA) running
     unpatched next-20261211 (b9e6e52465c9) at MTU 8162 (dma_buf_sz =3D
     BUF_SIZE_8KiB =3D 8188 =3D 0x1ffc), dwmac4_set_bfsize() writes
     0x00083ff9 (RBSZ =3D 8188) to DMA_CH0_RX_CONTROL, but hardware reads
     back 0x00083ff1 (RBSZ =3D 8184, 0x1ff8) =E2=80=94 silently truncating =
RBSZ
     by 4 bytes on the 64-bit DMA bus.

   - Receiving IPv4 UDP frames larger than 8184 B (w/o FCS, since MAC
     strips FCS) silently corrupts 100% of packets (20/20 across
     8185..8194 B) with zero dmesg or ethtool errors, e.g. for an
     8152-byte UDP payload (8194 B Ethernet w/o FCS):
       expected at UDP offset 8142 (Eth offset 8184): a6a7a8a9aaabacad
       received at UDP offset 8142 (Eth offset 8184): f6ef76ffa6a7a8a9
     Hardware wrote only 8184 B into descriptor 1 and spilled bytes
     8184+ into descriptor 2, while stmmac_rx_buf1_len() assumed
     descriptor 1 held dma_buf_sz (8188 B), splicing 4 bytes of
     uninitialized page-pool memory into the packet at Ethernet offset
     8184, shifting the remaining bytes by +4, and dropping the last 4
     bytes.

   - The exact same 64-bit RBSZ truncation (0x00083ff1 =3D 8184 B) and
     4-byte stale page-pool memory splice (16/16 packets across
     8185..8194 B, leaking 4-byte fragments of freed pages such as
     "815 " / "roup") were also confirmed on Allwinner T527 (Orange Pi
     4A, dwmac-sun55i / GMAC200, DWMAC4/5 v5.20a) once MTU > 4096 is
     permitted with BUF_SIZE_8KiB =3D 8188.

   - The enhanced-descriptor ring-mode 16 KiB overrun
     (2 * 8188 =3D 16376 > BUF_SIZE_16KiB =3D 16368) and chain-mode
     MTU 8151..8162 cap were found by code audit (no enhanced-descriptor
     hardware available).

All runtime failures disappear with this series applied.

[1] https://lore.kernel.org/r/20261112-sun8i-emac-jumbo-v2-2-aca0cf23cf17@g=
mail.com

Thanks
ChenYu

