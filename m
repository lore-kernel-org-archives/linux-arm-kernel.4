Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D4E2606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 19:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wj/hn8rg;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=nVJ+T8kf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ypRiE0PLvbTeq0QdpuL4F82eua+irtMLo6liIvLgDRo=; b=Wj/hn8rgs15Gdd
	5NbUcWHMCDX4TWoHdV2RdUmbQBSmICh20q+rsh5k/myhdrJ/4CJhV3KFIMdeRZ7bJz+Jlni8yrUmz
	/aQR3qNVpbmu/sTUX4swZMcmdXKnCnMoeT4VYYlpgxi4eiQPbPBTQNftVeK3HagstIBmr7pF35HmL
	g3ojip2TTT1qbBdgYk5XKIxUSE7Ch0FcvCUyNOsW2QarFzeeoD6oPbdhii3hA77fqXPDMBTaN74NN
	kiqlLK4LHA087dqaCHOZ6ROOh28AnywV0J8ODaOt5Suifp5T02Lp4Sqi2uZinkjZgONJlhqoRWeDr
	QpgWZOG6/ewdRLRlWIFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6AW-00000005dMH-0hxs;
	Mon, 30 Nov 2026 18:32:04 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY69P-00000005caR-2Zcf
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 18:30:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063453;
	bh=nFClxUwbnOdzmlCGidSVdJlPkyqaBDGwQfTpb49Z1Go=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=nVJ+T8kff9Da7tM+VqcNFkZUv6ZuqDmUVzGECP9F7rcNIdfK9I174q6xv7mZrFGQh
	 mCEml877tUqjK7N0Sfc7fIDZsG7BXXtx4cWWJYRoNUB/O+HJ66+8dYhZ1AgrauQKWK
	 j+Kw7vNd8BLlzhu6vsIEbBCTWito/21LY1WB4UvfgKoAgTOqgVYo4YdQseKCJSvqpf
	 /0eV7kmZVL8blQwv97IReRLYXdYqngyfJ/MxrXsNxM4IENoo3Sa9rOsYT8chtY/JwJ
	 7BFbup0luBqmU1poR348oIyFF4ec+TaYus1ak3tMxtXcBg95HjoZ7sUIpGi7c4iaIU
	 Rqu4VevvvMkoA==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id A52D417E09D8;
	Mon, 30 Nov 2026 19:30:51 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Maxime Ripard <mripard@kernel.org>,
	Paul Kocialkowski <paulk@sys-base.io>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 00/11] staging: media: cedrus: assorted fixes and VP8 4K support
Date: Mon, 30 Nov 2026 13:29:40 -0500
Message-ID: <179606297703.348956.13747067359938559619.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261109175016.42061-1-jernej.skrabec@gmail.com>
References: <20261109175016.42061-1-jernej.skrabec@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_103056_789371_C04D667E 
X-CRM114-Status: GOOD (  16.73  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 09 Nov 2026 18:50:05 +0100, Jernej Skrabec wrote:
> This series fixes a number of bugs in the Cedrus driver, found while
> running the conformance suites and comparing with the vendor library,
> mostly on H616.
> 
> Patches 1-10 are fixes:
> - patch 1 fixes MV-col buffer leak when the file handle is closed
>   without STREAMOFF,
> - patches 2 and 7 reject H.264/HEVC SPS and VP8 frame sizes beyond the
>   hardware limits, and fail jobs whose picture doesn't fit the buffers,
>   preventing memory overruns and hardware hangs,
> - patch 3 marks H.264 long-term references, which fixes MR8_BT_B and
>   MR9_BT_B conformance samples,
> - patches 4-6 fix MPEG-2 field picture decoding (field height, field
>   order detection and references of the second field),
> - patch 8 enlarges VP8 probability table to the size used by the vendor
>   libraries, since the hardware uses the area past it as scratch space,
> - patch 9 switches H616 to the 256-bit DDR mode, which fixes corrupted
>   reference chroma in H.264 and VP8,
> - patch 10 clears the sizes of the H.264 DRAM buffers on start, which
>   fixes a double free when a narrow H.264 stream follows a wide one on
>   the same file handle.
> 
> [...]

Applied, thanks!

[01/11] staging: media: cedrus: free MV-col buffers in buf_cleanup
        commit: 6eff75d7d9f8f6752dbbf716a542bfc437039d5e
[02/11] staging: media: cedrus: reject too large H.264/HEVC SPS
        commit: 36ab8e87241cd11bdc83f3797120e15aa1b504c2
[03/11] staging: media: cedrus: h264: mark long-term references in the frame info
        commit: 7598dad4b50961e8a7dc442ea5d6c40ec5b3fd51
[04/11] staging: media: cedrus: mpeg2: use the field height for field pictures
        commit: 628be510efec4a351383275676efb9f44a4fdfd6
[05/11] staging: media: cedrus: mpeg2: derive the field order of field pictures
        commit: 359030d60d61f86ef3abbb47427a4695de1a1dc0
[06/11] staging: media: cedrus: mpeg2: fix the references of field pictures
        commit: 8663f6fee9d241f4c71a0e8aa140178de1f8f2f4
[07/11] staging: media: cedrus: validate VP8 frame size
        commit: 23379bb0a5a4532b719199cc99e966010b545849
[08/11] staging: media: cedrus: vp8: use the vendor probability table size
        commit: 961e2e367dbe1a24ecb1e69bdb057527266dc657
[09/11] staging: media: cedrus: h616: use the 256-bit DDR mode
        commit: d00c0bb41a067901cb5e2169c2c18bd0b53491bc
[10/11] staging: media: cedrus: h264: clear the DRAM buffer sizes on start
        commit: a3132907339b705693df2c874ea97676669b159f
[11/11] staging: media: cedrus: vp8: support frames wider than 2048 pixels
        commit: e923da6c35a0ee3206186e3cd1756c7eeb7b109d

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>

