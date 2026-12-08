Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D6C606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 10:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t4+c/2yX;
	dkim=pass (2048-bit key) header.d=deq.rocks header.i=@deq.rocks header.a=rsa-sha256 header.s=securedbylima-20251205 header.b=YMj1EMmi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Otnk3rcarjVBO8g0x5NhSyWZhvZ/5Q8Ne7vOCNlGtbs=; b=t4+c/2yXRB12yB
	4d16HqsxmpaJdcWQ/w1s5sdxFNm1vdcmUv6ppQmijRSQkK2fpfvQi/AwrxWlBiTQZmgL1bJsrB6Ze
	CPK2So5C6nYvc0zce8JeZsbXCPKkPcr5Ov4uutbkM9lWS/sgQKt4aVGs7C1LILLH+Q7/ahhMKV4Ew
	rQ3Xf/uOcK2kRjqHHgA5N0h6DovvRjUSDE2kPzMNbw1rkVFB6E4WNjygtIsoB6mSRIpFIdstONfBA
	n7CIMxcILTABveZPa70qraC1nvJCsLRxwFaOrA1IJ5nA8AU5PFh9qX4/+CbA2ur2f+NCMtaHk3qqs
	es9ZrJhQukKoq1T/Ts5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xastq-00000008pBO-0D0C;
	Tue, 08 Dec 2026 10:58:22 +0000
Received: from mx5.mail-out.lima-city.de ([91.216.248.207])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xastm-00000008pAN-3d7R
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 10:58:20 +0000
From: Andre Eikmeyer <dev@deq.rocks>
X-Lima-ML-UUID: a0149817-e9fc-4212-9e7d-1ac21d1f81b9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=deq.rocks;
	s=securedbylima-20251205; t=1796727494;
	bh=Otnk3rcarjVBO8g0x5NhSyWZhvZ/5Q8Ne7vOCNlGtbs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=YMj1EMmi1uKOvWee31F32r4ejZF4WkrfLeiCePhibL9KfwEVqyAb3KYJiTv+Eg1I1
	 4DTqJaqctHxtVWHwSu575/uWnwsCnFmGMbowWAW7JoHUSNWk91KUUtaQuZHnu5ipJH
	 7MzXQiUsg+zSN25njIe64e+M0Ai1Y0c28B8sQWFHaWKGbbVasFKG6QyW8hfbJFLW36
	 pNLdw5IVDAUo+hFY6ltzul/4TaPApmmOITFdMyNVX1uyX94veE+NBQjkrZBCckKzdI
	 lGQNpvIRB1YKC17ONkZKaheXKyrXE23RtIAw3DftS9gzKhEThl1bYBcYqFujFaCSeC
	 4OaEsui5aAzYg==
To: Raymond Berger <ray.berger@archive.org>
Cc: Sven Peter <sven@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/3] Bluetooth: hci_bcm4377: keep ASPM off only while the firmware boots
Date: Tue,  8 Dec 2026 11:58:11 +0100
Message-ID: <20261208105811.129342-1-dev@deq.rocks>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130032506.27039-1-ray.berger@archive.org>
References: <20261127132501.262651-1-dev@deq.rocks> <20261127132501.262651-4-dev@deq.rocks> <20261130032506.27039-1-ray.berger@archive.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_025819_048742_58DA864A 
X-CRM114-Status: UNSURE (   7.85  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Raymond,

thanks for testing and for the review.

On the ASPM error paths: you are right. Every error return between
bcm4377_disable_aspm() and bcm4377_restore_aspm() leaves ASPM off, and
the next probe saves the cleared value. v4 will restore the saved value
on those paths.

On PC8: we are using more patches, Thunderbolt RTD3 and PSR among
them, to reach PC10. This patch only removes the PC3 limit.

On the -110 probes: we do not see them in the T2 Linux community, and
this series was written on a MacBookAir9,1. Which distribution and
kernel are you running? Is the 7.2.15 from your 2/3 reply a
distribution kernel, and does it carry patches on top? 7.2.15 is
fairly old by now, stable is at 7.3.8. Could you retest on a current
kernel?

On the rtcwake resume: rtcwake does not work on T2 Macs.

Thanks,
Andre

