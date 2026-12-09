Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E52606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 02:43:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xYTT31FE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jorma8PM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Cmsk6FWHlaHISPsz9+6VyMD3OQnyVGhCiualu6PNAvU=; b=xYTT31FEGoh7el
	1VorTiHucCtzbCQsMTo8EW63mZEMbACWO3VulybVDzC3+A5ImhzjSx2AqhJgg0x9EekJPXO+MNta5
	faBVNiSVFOkAXvAFXE0Tvk+kRcBmMdrV7S660x3gzCpCUA0xl+JpbeavwKG6wd5z5Nw/nK31FTZGo
	xiOWzOtfM7wUm4MeoQDxpOI1qNfkLM1kbMS3+XtTjCvBNEonJ0oGO1SOI9DqyWmzStiKiDkzXupdW
	ySRuK7XqNTkXF91CT4W03E9dzifG4wv6HR06yHMrII+7z6sgPfmZO+/GU7qYDDPohQmhpeV3ySSVi
	WU4HoiUEt1zOIPCwrbsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7ds-0000000AkPg-2pXA;
	Wed, 09 Dec 2026 02:42:52 +0000
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7do-0000000AkPE-0O6m
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 02:42:50 +0000
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so185308b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 18:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796784167; x=1797388967; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cmsk6FWHlaHISPsz9+6VyMD3OQnyVGhCiualu6PNAvU=;
        b=Jorma8PMi49156ECvo805qbe3JXJE7zLMcdDC8sjoXkMpj8vCnCMVK5xApvB4zFr+O
         8MnyHKPFkdG6lcWCwVYX6jzQYtziQv0SgYV6QbKEVxaZrLcbAX2UHPxc01ZWcwjzH7cD
         od8IabARVyvACz1QpEYcbGCfyok0THVkVKwViENkHs88KJiYWXFEVo1phy9QxBRHzDRt
         qUrVd1Z5xBywoT6V1EE/oNYZcmQkXCNE0ObGKZzSwModn4SRGUiezutTucxuGGA79E2J
         uqPAzphk8sM2nD4OL5XSgoBAyVpodTnsKls/k/JaG/Bj1I0/CwPAVMeXTNf33vOKIQIb
         kwKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784167; x=1797388967;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cmsk6FWHlaHISPsz9+6VyMD3OQnyVGhCiualu6PNAvU=;
        b=EuMYA4AbiVrQjxiz0/Q/PImNMLPjdcwSKDp9EkgtuzxsucOTg8XY5KEHf4XJw7hun+
         ZGFIrJmkmjfeBzTEY0s/ARc9muQ0/5xjfBV2jvpcIj5C9Df08SnEVlrt2tr5ULrLJTwu
         mF1arpKAvncIeW3ifO1hvoTs7tHQ0tlJFHaqrAV1RYgqFsQJvQL8hKFEqD3iRjomzSGn
         m0NENYdCbGQvfaNbmk2yY9P+JHuUii7xDSk3vcbZMC7Q0+WTVrioMgtxvNctwUsFkJgp
         qpK1uGnOS78uhIGQa83ZTR3NGQVEQosp+Ht1U2Cih1/ZLW/prqOA3szao4cv7Om0fNuU
         VPwg==
X-Forwarded-Encrypted: i=1; AL+hErHCaLtUoDzi3wHtTArTe6wpgSyrfcMTUmKRZZGSyic3/QafR1hER1VvVj7Lk3IwUF41ltkgBIG17mOqunke105Y@lists.infradead.org
X-Gm-Message-State: AB4q+uEIJBV/uaadzXTWGc/Xn9NPeaGWPUaoyB0c4WhbzEWC7DRE4zfW
	5bZE2QXlrPn2CQEOuu7rBq6hsqyffCK5U8IUkJfk+LnrdnX+TtdOMsiY
X-Gm-Gg: AZFdTZfSW5e63v9oSLklwLMF7EOOBJHxOFWoZc7Ec5yMJPH7bsLkoxYw7zH32NSgk5p
	lgteCSxhIdhoe6Qenf9Wb/+2qj3gTM6UW8D43SHxrk8JgyB1lQzlgV5SHQnkGANk3w8Nd9HICrZ
	yYtk0m9cMMRreLwmbVtmo3DbHTAJBWDE5zOvj9tpwsdBqXgJqWNTJy5fcZ3jSKOSGd/MWyG6Ufh
	uIoUgrHyCTGG16+R9IulUxGVXmvmkyR8kLOILpgzBNmCGT1UZ1+c/2g+txCtVzzb4+QaL+lNgS8
	TDEsp85WTswBein04GV6JO26ExIwT3LnChBGk88uAkEjbkbND9MBbP+fOEsbPAubFmXCd8zo4yt
	jElPHAP/yrUK09g1yaqpJda4Wo49pgNpJ0z6R/BJLFl9jqTD9vxfdgRCySvcCEK9poGV/2b7349
	/cJ/yRegapkAdPkDWbiIbkombAdn2BfPpYqiIk7mlxPy+Dn4k/QtBV9miheXHDUKLFSlqBKmh9u
	YnldYTlzLb8P9+Qiri0tymMlpuqULUwokVBYzh9uE/uJKzvFp0SMPJNq+xINCfBGBxWDNRRlvAS
	4STVdTQyTE7Iz3h8DbgN84dp0MJqfVZ/l7MxVTU17yrt2CKbtv2dyRlQmPQ=
X-Received: by 2002:a17:90b:4d02:b0:3b7:e593:f98a with SMTP id 98e67ed59e1d1-3b86f7529famr1734550a91.57.1796784166767;
        Tue, 08 Dec 2026 18:42:46 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8cc85sm6772125a91.4.2026.12.08.18.42.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 18:42:46 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 7/9] arm64: dts: phytium: add PE2204 SoC and Phytium Pi V2.1 board dts
Date: Wed,  9 Dec 2026 10:42:39 +0800
Message-ID: <20261209024239.38122-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <179662867069.586375.1845603699771499087.b4-reply@b4>
References: <20261204005905.29740-1-idleassetsd@gmail.com> <20261204005905.29740-8-idleassetsd@gmail.com> <179662867069.586375.1845603699771499087.b4-reply@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_184248_188436_B3A77D13 
X-CRM114-Status: UNSURE (   9.85  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

I previously wrote the DTS from bare-metal testing and the vendor SDK
and Gitee kernel tree, which carry this mistake. After getting access
to the E2000 programming manual (V0.8, Table 2-2) today and testing on
hardware, I found that 0x30840000-0x3087ffff is reserved and reads as
zero. Listing 0x30840000, 0x30850000, and 0x30860000 (GICC/GICH/GICV)
in the GIC node causes KVM to register vgic-v2@30860000 against a
reserved region.

In arch/arm64/boot/dts/phytium/pe2204.dtsi (gic: interrupt-controller@30800000):

-			reg = <0x0 0x30800000 0x0 0x20000>,
-			      <0x0 0x30880000 0x0 0x80000>,
-			      <0x0 0x30840000 0x0 0x10000>,
-			      <0x0 0x30850000 0x0 0x10000>,
-			      <0x0 0x30860000 0x0 0x10000>;
+			reg = <0x0 0x30800000 0x0 0x20000>,
+			      <0x0 0x30880000 0x0 0x80000>;

I plan to send a v4 updating only patch 7/9 with this change. Before I
send it:
- Should I drop the Reviewed-by on patch 7/9?
- Would you prefer v4 to keep all 9 patches together, or split patch
  6/9 (perf) out separately?

Best regards,
Harry

