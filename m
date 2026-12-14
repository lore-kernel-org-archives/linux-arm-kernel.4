Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F495606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 07:47:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2Lo6za17;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2gY4/xG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EeRW8kWOeq4ckx2LwrpIB47d7dlprSAoYs82N7By03E=; b=2Lo6za17IVcPQ5
	hnhB+UrLZd3WmAUx8D+1ULhWiv5/0dnj2XjBHhQqV5Jjx55pfs6wBrUOfwedoASXV68oS53PDLqlM
	gFOAmcdh4GTHJYXX4tvxeaZJdBlm0g6PLzDIOC4tSX7cmEpGtLYKFHaGkDXs4S2nycwPdLJSPQ5XJ
	xMS2hdvWZ2hswt8yOrpC6CV9aL9RDK+dCzeKmyO0UN35nmIXMkrfZfDlRpbfzgRn3DR3oGbiYcn7q
	4jZ7wahOMiq4c4iicoHFWaO0Ivs9vPOOqwyG7pHcVRA8bgCnGl2XPDA9D3f+QVpI88wRJpqQYl0p3
	HDVZYWNyihfNXP/yt8kg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0mO-00000006XvN-0GyI;
	Mon, 14 Dec 2026 07:47:28 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0mH-00000006Xoc-2pfW
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 07:47:23 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso32291055e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 23:47:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797234440; x=1797839240; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EeRW8kWOeq4ckx2LwrpIB47d7dlprSAoYs82N7By03E=;
        b=d2gY4/xGp87mnlyaP/mGBxWeGRlnV66b/FTrDy40gG/dCPxk+mldrHu6fruc6OKt05
         9pxZqlZKZxkuUR8eC19RXkO8dxpk7uGSsGT2pxNKVnXUYfQakCl/pMOuA5pASgu/H3Zq
         BsnxYNqRLNQDd9albaAP1/r2EbLULPizUzgvo92rzMl6NU+zbWoD9wW4CkRihljU6SG0
         0zkdDNqQl/h3Dm3+Eiv1drJPpwXWCNxBhs06vpPDo+Kp7R/rdFhy4TQELxqjctDMppy2
         SzkfwnnMM30bHmGrBQJ9YmeUZKd4EMJ+olW0n3iQzLSo209PvTWYGHtwGAeF3mMOYGMP
         YbRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234440; x=1797839240;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EeRW8kWOeq4ckx2LwrpIB47d7dlprSAoYs82N7By03E=;
        b=TGTNQpMbSk7YviNK374/jpuM5OaMoXJmdh9z2PZCl7sCM2H+r7KdXMooWvR5zET8L1
         813yfhzFtNlQ1fllkFnu4q8chjUnrwTnZUmjfy/XEowIHrkmPb7RJoP66bD4vaeqG1va
         XKbgKCTlNcZxHnHdNAxozuUrdA/nbKcZaM0UYVs1MSvPfPGtN91s7hkBQ18fwplwzXCE
         7vFbod91pa/cTfBX4DiWNk6iEj/coApz3eVCbwE4H/KqYd6/FPylMWY+1QPdffVjR271
         2HVUVoeEcweDOZVCqTACrZuKkWzIcIAJXPFOiXbX2GCv6gaSr5fY1ETR8m5IUqKliWWN
         u/iw==
X-Forwarded-Encrypted: i=1; AL+hErGiCw/m/bBscnUawkSeS1uFFhSuRMqQEB6VRmK7wDfRlhHXHVEDvLofcI8iznYg7eh9w6dHMD70bzrJAr2wSeeE@lists.infradead.org
X-Gm-Message-State: APuU4Z/1SA3S9ZWRtn4ADyjgivdAEcxsXPVvhtF3ET+VB/hYx2Papl1a
	oYAw3zjsDyN0IJB8MkD3Mw3ysoi6clbt0kzpIi9+8N9O3xF+kfRkjy0/4bT1XMF6byg=
X-Gm-Gg: AZFdTZfDGdtMIGus7k+Q+Zs0hChLoackMlUvwSY68qExAWOSmjxwZ578nSjRbqasXGt
	uXllu0yuK7/ih7BEAqk3UA5gyza/9uOS3LdNnquoFPjcvUR2VtB+Da9CirwFfcV1VL4dt+hwfx1
	jK2O1ba1gQPPVi/uerW5hbD0A+45GujuzoYJn1n4TEVkYrFTFJRfwnEZv+r3524XnhgsYHp9cl7
	1opeAr4fvy5EhB7X7WAabl/dGTyUTGvUpRz/AYQzyCV6qXdCAIr8Q3l/WNhcJIwaCPKeEud0ApZ
	XKh820qa/QBIMmyHSI85G0dPAwe7qYYFgHsHLFVTCQc++Q3ZHKm4KF4aKcaMFS1o03xkBEQ28yK
	KHfdoi34aX2WiFtNtzk8oM7CU3he2aQheh8ZMcB2vc30HRd10QhYRMTgdpokA0ebfE4dgKj5Z66
	Z9wIx1/XBQ9k5YgKOLFB9u2QNaDh3Lazd16KSQDe5Hf98osuGC6+90VQd97lHmT9Y0hAVDEplOq
	jYoCarYSCrl8lHg4DDSTtshe5XYfo1x987hyYSGzbs73/CyGyDWYNOwRPPbkumlfTUr60pBDMcC
	XeC1RCuQZ9u10adDS+fx/U1DFls2ROr3UZ3XGQPH2EXf3do6eHAJVULtAEMgDgiGXjQRc6/j+5X
	DPi+Df+xDfzeKTmmuuoNzikgtqIUNL+aSQFeUpBzZZrF+VPetq+UXW+Ni++6bLy/JAEmyRM77w2
	Un8pgooBYkXvvobbkT
X-Received: by 2002:a05:600c:4f41:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bc368888cemr100293805e9.19.1797234439510;
        Sun, 13 Dec 2026 23:47:19 -0800 (PST)
Received: from navid-pc ([2a01:4b00:a856:6220::a10])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a469bf6sm214598555e9.3.2026.12.13.23.47.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:47:19 -0800 (PST)
From: Navid Ghahremani <ghahramani.navid@gmail.com>
To: Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>
Cc: stefandoesinger@gmail.com,
	linux-arm-kernel@lists.infradead.org,
	arnd@arndb.de,
	krzk@kernel.org
Subject: Re: [PATCH v2 00/24] ARM: zte: Add support for Sanechips ZX279128S and ZTE ZXHN H3600
Date: Mon, 14 Dec 2026 07:47:18 +0000
Message-ID: <20261214074718.1278248-1-ghahramani.navid@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261119103738.3525992-1-isasmendi.agus@gmail.com>
References: <20261014072109.1759502-1-ghahramani.navid@gmail.com> <20261106190828.3823287-1-isasmendi.agus@gmail.com> <taToYWqTRsyGXzOXNcd5Qw@gmail.com> <20261110153522.1620088-1-isasmendi.agus@gmail.com> <20261113003635.3664249-1-ghahramani.navid@gmail.com> <20261119103738.3525992-1-isasmendi.agus@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_234721_728623_2B13AE94 
X-CRM114-Status: GOOD (  16.91  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Agustin,

Sorry for the late answer. I lost one of my H3600 units to a short
circuit and had to find another one to finish the code and the tests,
so everything took longer than I planned. I have a unit on my desk for
testing again now.

Agustin Santiago wrote:
> The stock kernel makes the PCIe DMA hardware-coherent: in
> zx279128_init_machine it writes
>
>   0x00a20080 = 0x40000001, 0x00a20084 = 0xbfffffff,
>   0x00a20078 = 0x00a20088 = 0x1f0f1f0f, 0x00a20000 = 0x0d000000

Nice find, the numbers show it is worth having. I will try the writes
with dma-coherent on the PCIe nodes on my unit, with md5 checked
transfers like you did.

For mainline the writes need a home. Do you know which block sits at
0x00a20000? If it belongs to the PCIe side, the host driver could do
them when the node is dma-coherent.

> I can send it to you.

Yes please. A small hook in mt76 fits the OpenWrt PR much better than
my version. I will run it with the same config read loops plus Wi-Fi
and Ethernet traffic, then again with the coherent writes on top, and
send you the results.

Your BMU fix also cleared up a problem in my homelab. An H3600 that I
used as a switch there still ran a build from before the fix. The
machines behind it got frames whose length did not match the packet
inside, and some of their own frames came back. I put that unit on my
desk and let its CPU forward traffic between two LAN ports for 10
minutes on each build. The old one gave 7,996 frames with the wrong
length out of 8.1 million, the one with your fix gave none out of 8.4
million. The echoed frames did not show up on the desk with either
build.

I will keep the coherent ring in mind for your WLAN offload RFC too
and send my comments on it once I have run it on this unit.

Best regards,
Navid

