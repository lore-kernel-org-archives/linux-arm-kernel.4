Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DAF5606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 06:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PuZO/lZB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lleMXgrC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9LR4gd/qSmEyrWL0VYOyZU32KfMMuTu2BRYAU7CqVHc=; b=PuZO/lZBpBEkXW
	iTJREVayoKWCRMgxoH7yJK5PEfn95QNfsNVgtc7Ul2fFdQba0kPeYrHDIzmllVuthTofSKFASn+2K
	RDHgHVL6EGqpg9JORCZMRXKUEv47ZDrU63Lsch8CgVoYMr+DlNDlc9d4dfpM4NIUQJwNN7sZF+MWI
	abK+7G6CqRotKqP+kPF3lhG8PkQ0sjRejwQRs0zTy/tY6OIX63ToEjRPgwWQPJQv8E8mmrEx7GZj8
	FiLe3uL3mmF7WWJFZUN3vIp37GZmU2Gmwyp5PIMXRtfZ2/1/PQyjc5xUJXuueJupGAdfWVjuDox3K
	rtR7MOoMWm/g78jlKFAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa5LB-00000003JGK-0YhA;
	Sun, 06 Dec 2026 06:03:17 +0000
Received: from mail-vk1-xa2f.google.com ([2607:f8b0:4864:20::a2f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa5L8-00000003JFW-1oOn
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 06:03:15 +0000
Received: by mail-vk1-xa2f.google.com with SMTP id 71dfb90a1353d-5ecd9a400cbso1284642e0c.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 22:03:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796536993; x=1797141793; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9LR4gd/qSmEyrWL0VYOyZU32KfMMuTu2BRYAU7CqVHc=;
        b=lleMXgrCtkUjxZlLkOjLiltMODlkIRRpCJolbc4PxwVEipGZKf7pa++YLuraFkJZOl
         cLc4Ys4MR7aoQhEoUbcx1nsh9Xge4GYtxdo9UNsGtk/LQ9mv5hJ+EOwJQ42EDplklFFB
         5LIrKnz+3hTG5oT87xAg111xr5LCpungkncqTa+AD11Tc173Dss6W9zfTL6Kt8B1kkm3
         tMdLgfdd4N35LASUGCVpCQ6cE6U4XqSl5eUVdbiatwyFwOuBfs/a313kfiNHdQKn6pDu
         W5wcn3g+IyeWSn+jnp0OHaxzzhFPx5u1WrAwRYD4oUSjkTpvzJ7OE4Ye+1QCsifzd38+
         5xIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796536993; x=1797141793;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9LR4gd/qSmEyrWL0VYOyZU32KfMMuTu2BRYAU7CqVHc=;
        b=KZXSuJhPLyhOSgnirGRbAo2skxFODxt4eeLDgkR3lmCtgzsFZjJK9BFFZwA3NpZrEG
         8JNQp9Jhnjjyy1hPA037ClLfhfZTXZQT44LOtHdK+llR4uSHYxZ91LfwYHDzNAUjzeDd
         6CF51XKE/2gOFSa9y6PYit1Tdjxc5UEDb9enc/5JkR8emRIbH1eLSBuD0SlOP15NSgbs
         GW4AUyYE6qasGtNNPRgLU/CiqHC7t0MQ3fGZCakeM8pvTIjTTGpv2M0HJpZ8RdBRCzlb
         k8gPAjePD6Z9DRT0enT2nKHUn7ZPa/GzkQvrc3CXKhfzVFn0tVgJaWo3Qisj8rngg1r2
         krYg==
X-Forwarded-Encrypted: i=1; AL+hErHNBgPf+jcaQJZFp5EDbSnJa8i8kWkWVC7Xzm5Wi8TcjWPTNMDC2sRTDcY/U/W2DNeHLv7tFFfo3BY9YxaNgprg@lists.infradead.org
X-Gm-Message-State: AB4q+uFtbgG82QnxZ2pKmrgUxwSqA61/anUqOfL/pFoSkUPFakrWj/4D
	3NeNTDyuX39cm2obWJRUJykgWJ+SAwRBqTpWxjiU7zY3uZycJJFZ56O9btuj8A==
X-Gm-Gg: AZFdTZdrl/OVZGyJtV+8jMJWkDc3MXawXzj1x9YWH3C9IuLn1BHT/MnnMU7gRFvDPNf
	hkAhLqPc6NWnPteTg9PPU2K6RG1STku5yuoI3S6wYdVmcCNjyxlfLwOSyfmo7YiQtKSY+p6J7Pd
	l9CvMF3x0TIl7GuMRXiHVOtWxWq+L0ekIhpaM32bhCmYca7FLitBNdpwuyOQrFvctgSK5vlPj7w
	fCplbpYe8RewwwKEyFKgEhmEWwTHaNdi2WHVtewdscZ+DKFNqTetjq6rmeXSPlMjVwAng33PYqb
	NV+s1G13eLWvlZAN675WCrI1Qpdz6i96rwhR8QRZATHwNWhxglu6TATlRBGG16BXUbWvBC20Eb2
	8vysVJfnZiGIoguvuMw1RNiRNWq5bpbN+NZescJazMvh6DJ0vPsONzjPdxhU64wm03zt4FXZs1U
	QSn41RTWpKaiP1avPLTUSqNjcOn8LlCenSVzRo2cGjqy67PiAHPnAwv4Csbabi+YLLUeR5rkYOL
	K9d9IL+7Fue6N2x85rI+1S0JK13uPPLdTdYR5ehtOCo5sT4sU2bPTCDf+8Bc/HaRNmr7Q4p2waZ
	EQmgSb+6TlcLSNKwRpk1SmfWBwQqy/Fyn0Bb7U+PfB+EQrZGhd8YQTrACk1fBGwaVNBTawEKd3T
	WdjRLrw==
X-Received: by 2002:a05:6122:431a:b0:5f0:12b6:1d8e with SMTP id 71dfb90a1353d-5f01ce940e4mr5999029e0c.6.1796536992689;
        Sat, 05 Dec 2026 22:03:12 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f0354d5201sm538412e0c.16.2026.12.05.22.03.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 22:03:12 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: wens@kernel.org
Cc: andre.przywara@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>,
	Daniel Golle <daniel@makrotopia.org>,
	"Alastair D'Silva" <alastair@d-silva.org>
Subject: Re: [PATCH v7 5/5] arm64: dts: allwinner: add Radxa Cubie A7A board
Date: Sun,  6 Dec 2026 01:03:09 -0500
Message-ID: <20261205-a733-dt-v7-11-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAGb2v643D+5GhVyNSfXS94VLsOufM65--WSspg=RYsvgKMvUaQ@mail.gmail.com>
References: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com> <20261203-a733-cubie-a7s-dt-v7-5@gmail.com> <CAGb2v643D+5GhVyNSfXS94VLsOufM65--WSspg=RYsvgKMvUaQ@mail.gmail.com>
Content-Type: text/plain; charset="us-ascii"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_220314_483653_61E34E13 
X-CRM114-Status: GOOD (  10.67  )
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

> > +                       dcdc7 {
> > +                               /* Voltage set by DRAM init routine */
> > +                               regulator-name = "vcc-dram";
> > +                               regulator-min-microvolt = <1050000>;
> > +                               regulator-max-microvolt = <1100000>;
>
> This is vcc-dram on the SoC side and VDD2H on the LPDDR5 DRAM side.
> There's no given range for the SoC side, but for VDD2H it is 1.01 ~ 1.12V,
> and nominally at 1.05V.
>
> At least we should align the max with the other boards at 1.12V? Not sure
> why the bootloader is pushing it so hard though. If nothing else comes up
> I can fix it while applying.

Yes, please. 1.12 V matches the A7S, which uses 1.05-1.12 V for the
same VDD2H rail.

Enzo

