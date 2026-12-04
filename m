Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C044606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 20:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K08yNqUx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aU1v9WF/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RFtb0cE0Vnt3qHjGibXjbbAPeZ2KRyR4qfh7PCPfFhY=; b=K08yNqUxUvG0QZ
	EayWZjm1Ys2dkVQrONn94Ryblhczu4f+jzIIX8Qwr3r7h0aM1Z1xvOk5SFNm+efdApRN9h7DUlSm6
	jw2eZXpuQ0Oets1hTyCaGoRzv7wA5Otvrhq9IUNTe5X+bKPhIKIV2+keN5TO/SfAHB2WmnQtM2MjI
	+Yp3DX51Irwt2FpHBmJAxSYAfB2mEEuTdVSEiTRJnmK4O7oRHDfwhFBjmOUPCxxYSpiVqYrNL/SlP
	YPNAvFJ+4vp4hQJNnSBKAP1XUqBQ6BJR/GO4MxEES6mwxIlTRVugt+S7YJ/zqLymmNqhEcxEv2Cxj
	WqBLiUNYwL+CKxYC4ACQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZzj-00000001SdK-1kbX;
	Fri, 04 Dec 2026 20:35:03 +0000
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZzg-00000001ScR-0qxX
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 20:35:01 +0000
Received: by mail-pf1-x436.google.com with SMTP id d2e1a72fcca58-8ca6a12efd9so810318b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 12:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796416499; x=1797021299; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RFtb0cE0Vnt3qHjGibXjbbAPeZ2KRyR4qfh7PCPfFhY=;
        b=aU1v9WF/UuI0cSk/6keZ5lyUccii7a7fOZzKyGUXB67T7Dkb8M2fL8bVVrDSl8aO2p
         Zxnnc/Xv4Zhu49nT+I4v8XiZhiWwBfY5r8LBEVxNSBrUVmb5UPK/Cz6PhS9LwB7qTfBH
         8slG/U+1EQ/4F6T8ZQfkTKUVGN6uxH79rqr2QcHHMXD4fmmYu45p3QZWvpRVmVcLRZIw
         em2C9GRlol2BNGjYFQVlh9Nj5QZbKOlUK2A2l/mm0dy9P2mS4/btl7NXrJYrhS7A4l9x
         pqnLI3t+wYGuZjqJkk03/QACkKja0S+ZiwaITzH7Lpla569UDjXO3F5ljj0M/fr/pYQX
         7rng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796416499; x=1797021299;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RFtb0cE0Vnt3qHjGibXjbbAPeZ2KRyR4qfh7PCPfFhY=;
        b=y6jHLNZj+O9xck6h1z5qt87YHC/bZ31QmHRqjnT8ZjSJErme2EG03YCnMjh/zVNWJa
         VlyIJfpxYd0LymVx85WwY1XeP/a6aAvGG8upiYKtkASzlrQyN+mMvh0NEDXopM70tiuC
         kVBcX/OdYmSa0yF+G5TndhH1GXO/RkjsTDxo534wT6Wa4CmJSdh+iWx8VblApnRLCI86
         oQXXLEINVh/XotiecPftRut2fx1HN1owWjUTzI0OhAbbMkB93WzDda1zGxXEgOI0+TZt
         dj2qNQyahN+E6C/a9uuP5CuVMDp5NXN4gqkLsWqwZDCGNzM9i2x0P47BPVhhGUZzLXSA
         qekg==
X-Forwarded-Encrypted: i=1; AL+hErGlQ0wCl7o5WofOWVhPhx7fy98c5KDBfLeizCiB9M8AzbFng8HNicqwiku68UOgKhpHf4dtL3eNIq2eZdkHPnK2@lists.infradead.org
X-Gm-Message-State: AB4q+uHDuX0Y64FwspeJEoRZN2qySod2fypQgOok4uUnxg22eEMyUUL3
	KNMvFeNEY/kFas6MLqDavAdawmyD2XnLdTURF/jR7Oy+gNpCKYqGWuwm
X-Gm-Gg: AZFdTZfg+xVSrNCP0CkwQ2u+p3cUvhDfJbvjQLLlnQxGJUne/tUNK9KDailJ/o/jVs7
	DH/o2QTh4p5vHEji0oyzinhTdGKuV2J5dIptcUWKiA63ptVB+J+79DXoIn/OU11tnyVHMdUyXYO
	ody318nwh/afoP8xWa+NpqfGgxHKuvn4B4U54GAJ/ZgpxHRDTbcOUgU/8V868Ujw9GpQZhu8A+/
	oD4IuDcIdZIwZwUt5fJgmWcfRaOLa/uNYLOnHOLWH4HbNf+2nrXT9fBzLICSvJ1px/rwyHmgkSi
	irBbJ0fweuXuleOrDtGBGiRrEcQ7ntT+jAaXi56bxnsj4DB6OdydBHXsMx4WmhsDYYMHn555gRT
	bDcpXDV5OFkdPvARrCRRQ9eGxXUfnn///h7yKRF/i+k7zIvNJAq8fE1K9EcuInK34Vj8ZZ+zRFt
	pp/gB01CxrUtXePXxdbqmjJuRXLTkq2yaZclMOgLDyDNO4al0LMeG6hYkWcCVvKJM59S4q577Jt
	6oLRJeujXL2BWdTT6oco+ylpNYslRPMES8yE4t7J+L54WqL0Wh7oRYPw49TSUIiG/x5HEwVTixW
	JcdaJaRMd/ZpYDmSanIZcHrdd7X871Id6q0U
X-Received: by 2002:a17:90b:5292:b0:3b4:c0a:9b01 with SMTP id 98e67ed59e1d1-3b5e0622d37mr2306964a91.35.1796416499156;
        Fri, 04 Dec 2026 12:34:59 -0800 (PST)
Received: from DESKTOP-NM9EKIA ([2001:e60:8509:32cb:87b:3644:198f:9c15])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5de04dbbasm5323987a91.6.2026.12.04.12.34.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:34:58 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: mike.leach@arm.com,
	james.clark@linaro.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	leo.yan@arm.com,
	jinlong.mao@oss.qualcomm.com,
	tao.zhang@oss.qualcomm.com,
	jie.gan@oss.qualcomm.com,
	jingyi.wang@oss.qualcomm.com,
	abelvesa@kernel.org,
	linux-arm-msm@vger.kernel.org,
	coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: arm: qcom,coresight-tpdm: Allow arm,primecell-periphid
Date: Sat,  5 Dec 2026 05:34:54 +0900
Message-ID: <20261204203455.16-1-26rote@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <d6e12a58-ddc4-40db-9037-6993bec6bd5a@arm.com>
References: <20261203145953.1889-1-26rote@gmail.com> <20261203145953.1889-2-26rote@gmail.com> <d6e12a58-ddc4-40db-9037-6993bec6bd5a@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_123500_467742_655B50A5 
X-CRM114-Status: UNSURE (   9.52  )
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

On Thu, Dec 03, 2026 at 05:12:50PM +0000, Suzuki K Poulose wrote:
> Do we need such DT bindings changes ? This is indeed a documented
> property for AMBA (arm,primecell) and is used by the AMBA bus driver
> alone. What is the recommendation ?

Hi Suzuki,

Not anymore. v2 marks the node status = "fail" instead, as shikra.dtsi
does for its DCC TPDM, so this patch is dropped:
https://lore.kernel.org/all/20261204202341.1456-1-26rote@gmail.com/

Thanks,
Joonhoe Kim

(Resent with the original Cc list; my first copy went to Suzuki only by
mistake. Sorry for the duplicate.)

