Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E47C7606A6A3
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:00:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tvuTX2C8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i3WLuVBw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KHqdont1seoczR4Qixhc0RDzUKSx7NwJCu5TipI6VhA=; b=tvuTX2C8wxbUGfIi26+nljII7a
	nNHhTaWNi2vVRjHvSDrz7pH+2MRDUmnEnmdXVU7ee86OwegsQaiim0ljuJ79CZhhytbio/mO5cQjV
	XRmY7+M3NQmVHRo8pw2rc1F/wLy99qlMi56eUaVNzSVgYekY1smSeVuvkdcv6Z6y8HetdzxOVF7nc
	+a5dTdZE5eibNQk5DdFwqnHQLYOILphqsHW3NhyD4maElvbck8E7Wd2CsUA+732WI6q0bk6gVSe67
	4Pb2b3s0/ZJWFZ7Xs9z5/3pWKYKzlzz5AeX0EyAacKiZARhxHGeeALGvkAg1v6JgFU4nLBjcK1aFP
	5HkhaGGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8I0-0000000F2qH-1B31;
	Thu, 03 Dec 2026 15:00:04 +0000
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8Hx-0000000F2p1-2V4x
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:00:03 +0000
Received: by mail-pj1-x1033.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso720351a91.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 07:00:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310001; x=1796914801; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KHqdont1seoczR4Qixhc0RDzUKSx7NwJCu5TipI6VhA=;
        b=i3WLuVBwqFnmQnHUCvsDQnX7HvayvnXUfdUGpKZDE180L78sOu2VUgMqYpi0TWgmZP
         fnfqws9yqDJeTD/BuXjMv9kI8kUG3rnhLM+aVh/B4hVgvr13bBELgRNuLNOb4bKujCls
         ZnmJibdaX5jYuMGSwy2QOJPKjP4PGxNyd66Omy9C12RXrN6F+EuwBWNQCU9WukEy/KBQ
         HxP7wQvkA66kDEH+rjwDVCP8E9WN1FvnwEodfXvcX23ORl0dxyncWeefL4wAim7h66L/
         CM2L92QaWj4CW34bICFR9fqzil3n+gKW83OWyU2LMfnqu/6bW8wBxg/sXi43WmJefdQZ
         95VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310001; x=1796914801;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KHqdont1seoczR4Qixhc0RDzUKSx7NwJCu5TipI6VhA=;
        b=D7O1Wu+M9JDxJ6AYZvWYVNU6PAHRStzSBoiXGOiA1ZD5wfu0BNjs6UbO+lC47YSMR9
         mdr7ow6P3BtFIpq4W+r57+hxXWpspGl/HWYSWB4FYSDQaJCoAmYX1AnzuJEkVbtfjPh4
         SGeIxqXLH1/2W2L6cHNjQlNlNZLMdnfDIlcvsLZKNDVnSVCTgJ2CAreBhiqCeW1X8O6r
         fyRFtnAH8iev3ekoqugG2owVhhMwjA/DyNg76m2qga41yoZHN3o5eFoHdv9kuEUeCwve
         eLZivfweJBOGOIpWVxmlNJNJYYqh4yekripNjLuG9e0nCX8e3w6eRGy/d4mDSqM6z7lr
         403w==
X-Forwarded-Encrypted: i=1; AL+hErFtfhQH6FqCgWy7NhIEa1SNE6/GOlHCUic0asPt/F3MBYrivqSBcmXP1NVCKepHu/CvmODMlaNeTki+g7f0FdEx@lists.infradead.org
X-Gm-Message-State: APuU4Z9sNxa/3fFeWnZhC9ZhkrH5fkHVXVJLrLOkfeXNnxtn6pkZ270/
	6SHH8oZKLX01lEXjO/kqPRx7lx6mPser1uUk0PexP52zl5hzZrnjmzXM
X-Gm-Gg: AZFdTZdiRBNblTsp9EN/4BZQ1zL8A3lyu5xKagRcu8G34YpKok0IRA5m2wzYMrLAbjU
	cUvHrnmhlE4lk3DZcH1Hpi01OWDuTsPwtXwogchL7SDnd7cyhsK+0u1zEknNpd+aD94vYKEDJGA
	5LNzei7BYEi5XXo5Y2M0xFrqdGpWW/pMcplf/nuPvE1sTOwAPjJOCQGDNJo/XJgfT2hCDj76oig
	ZKeRGFwkL4h/3LK59H+TgKogA9dy37I1MbKeTKc4g6CpQJfYB96pZ5n45vn7/b0FT68Kgksqhrx
	0GABC/ZbtdtiRgHZyCSxiOFXgopjrZ60w9RA2ev/awYUkflEbBlkm+he7YsgRbDPxZKNK1SmF84
	rp3dI2yJ09dwY95LIsPVi1qxgMvg6Thw/dLAvwhA/Eor+DnwZvKGBNDazShBkBZnkJaaRL7Yv4w
	ge0SfIX9Xl6qIT7lx+B5Aza+fOietObQCxZ/msn15xNUXNYfQLvj08JL2bb17O9KkMVf472ivfv
	ZEXB3brsQ4bMtsIkiySlO+tZ/nFiCRoFToi8yFnGZL9uoIh9m5spQ5jyQsJbv98SvI7i8Ie506U
	quXzdDIFeQnxo+ZRMVnvBC92mw23b7/+HXJLX8DyRxhiKXVZcL9kegwyBQ==
X-Received: by 2002:a17:90b:2e8d:b0:3ac:b6eb:e0de with SMTP id 98e67ed59e1d1-3b5cb5f62d4mr1409743a91.4.1796310000643;
        Thu, 03 Dec 2026 07:00:00 -0800 (PST)
Received: from DESKTOP-NM9EKIA ([2001:e60:9548:cb42:810d:3937:188:4f69])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm4713721a91.5.2026.12.03.06.59.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:00:00 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: suzuki.poulose@arm.com,
	mike.leach@arm.com,
	james.clark@linaro.org,
	andersson@kernel.org,
	konradybcio@kernel.org
Cc: robh@kernel.org,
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
Subject: [PATCH 0/2] Set the peripheral ID of the Kaanapali DCC TPDM
Date: Thu,  3 Dec 2026 23:59:51 +0900
Message-ID: <20261203145953.1889-1-26rote@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_070001_666272_56B51684 
X-CRM114-Status: GOOD (  13.19  )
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the Lenovo Y700 Gen 5 (TB323FU, Kaanapali) with recent vendor
firmware, the kernel hangs early in boot when the AMBA bus reads the
CoreSight ID registers of the DCC TPDM at 0x10003000. The vendor
devicetree sets arm,primecell-periphid on this node; patch 2 does the
same, and patch 1 allows the property in the TPDM binding.

Patch 1 can go through the CoreSight tree and patch 2 through the
Qualcomm tree; patch 2 needs patch 1 for dtbs_check. The series is
based on next-20261202, since the TPDM node was added by f73959d86c15
and is not in a release yet.

With the vendor value the upstream TPDM driver no longer binds to this
TPDM. If you would prefer 0x001f0e00, or disabling the node instead, I
can ask the users with that firmware to test it.

The board devicetree for this tablet is not upstream yet. The change
goes into kaanapali.dtsi because the vendor sets the property in its
SoC devicetree, for all boards.

On this tablet with firmware 18.0.12.104, where the read works, the
board boots with this change and the TPDM reports the fixed ID. Users
with firmware 18.0.12.187 (global) and ZUXOS 2.0.12.043 (China)
reported that the same change fixes the boot.

Joonhoe Kim (2):
  dt-bindings: arm: qcom,coresight-tpdm: Allow arm,primecell-periphid
  arm64: dts: qcom: kaanapali: Set the peripheral ID of the DCC TPDM

 .../devicetree/bindings/arm/qcom,coresight-tpdm.yaml          | 4 ++++
 arch/arm64/boot/dts/qcom/kaanapali.dtsi                       | 1 +
 2 files changed, 5 insertions(+)


base-commit: 799dd936553182df5770dde7f38d94c8337df75a
-- 
2.53.0


