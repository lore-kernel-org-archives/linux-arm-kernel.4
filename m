Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0ED2606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 14:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NcGGxLEI;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=csaniskO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qMf1Gb+oB73g3LgXSK6QT8TApcT03h44Ll7lA3BpQLQ=; b=NcGGxLEIzzu0mR
	QY3ESWHZabOtNG6ikL4YaQ1tk/QaSD54zNd4vYmrM/psjR4E/xJ3scPBkZr8l0n0S9OGfw645FC/3
	q4aybrYrxJcsdOdppcUyuukFlo8Qo8P6rbq6OV1l35rQn42ivmz8JYBVXCAxEcmpqSAMTb08xv3SE
	X6KYZKzw4OXDBZYDeUlYZFB6h9MSRYlJdSw6ac0+qlJP2/gS5O51NqmDyf8afyEmCxOrG6RswkjcP
	4eiXD5ItfHxXSFo1GlmiwLvWAX8N3bpwliub72YiahIbEKzeERv4RK7jM+Cs2MpCcDR2vlwYr1ioh
	LEN7SdAJmMVfCBw9ibdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCAv-0000000Gzng-42Em;
	Thu, 17 Dec 2026 14:09:41 +0000
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCAs-0000000Gzmn-1lpz
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 14:09:40 +0000
Received: from mail-lj1-f200.google.com (mail-lj1-f200.google.com [209.85.208.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id E49463F93B
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:09:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797516575;
	bh=qMf1Gb+oB73g3LgXSK6QT8TApcT03h44Ll7lA3BpQLQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version;
	b=csaniskOGPdU8geMAZH1hYu6zQmjUtG7BDpQr0A4DKM0mJRN+6cbek8SWnoaDwhaC
	 Go87ETV93BnSTamOiKieKYVhA0fDeyswPDpHhTk/iq0hFV2KHZo4YESFQHoHoWSy26
	 dWC/gvsWd8AhGFbvkxrMFVDBdpbXI3UOjy3QUxMGbyq+ps34zFSBo9w7SO6VIA5uik
	 fe08heM+TtgayCT9T4yIb9DYy5sC0wGZxp1sC17wF4uuA7fAkZW5xA+2G3ge/Z9SsL
	 r1zCmQ7U6FVyc+PrAZkT7Y2oUCjUinrJHqKdTlu6a6etjcy8+BM8kTNW5FTjCokokh
	 he4D9dyiqYitWW0Si38YtoUqEM0Q7cPARMltAjzY6xFb8CgGhzuk3owjV6aSbKmvtg
	 vIZrDTo9stqrAHTVUsxxy+HAq2WlKcDyBpJDmkAAcIrQOcivBBsGJuIhiqISwneCCS
	 PVjygepBkoSL5M6qnfJVLa164Ro57xzfdesuDlRaxiWQexfZMkYofegWIrE2OuRqTU
	 49vEDpIN/OfP7JwLS62Tr9T7FZXFBEMMSBRAzUXg7HlHPnhjQuqLgfxwdObPKsxKHM
	 +Kg8cXTkcLjGSYIdDGalqL5ZWrkRn0PE9cltQa5aYmDoWjJh6voPIbdqj7bB57gCtD
	 9Q2vbRyDlFobMjX6B65VTlYg=
Received: by mail-lj1-f200.google.com with SMTP id 38308e7fff4ca-3ad003ca520so2896881fa.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 06:09:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516575; x=1798121375;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qMf1Gb+oB73g3LgXSK6QT8TApcT03h44Ll7lA3BpQLQ=;
        b=Zhe3z8cbHkaLaoGwgMbRm7D7AjPF5s3JrNKB8HR7Mx0bRKn6gHtOofN6vQBwwBkpie
         NmfPArb2eoQX0zIIADniHSOukpbk9KyHuLYvsFAOMXCVJEEQXxjhe7xXDc0nJpcdCvfx
         9Wh2h7DYj8urWWEbj5z03JTvrxmVMpqOxZhwYhSV+fRxh0V4reFNM9ae4ROAwwxBLJBj
         6RTUCWqyhAOV2FmevilsjkzZLY+/rIuQJDt8pind5hXap8gb9OxaW9TbCtYb9FN2Fi6h
         4AgR62fp8XUdwI4rZoiVkHvZSx7s0z3/1u0kWuUQHIToBa9PWDTSG+xMbRBA50TTbLtc
         cULg==
X-Forwarded-Encrypted: i=1; AL+hErG0pZPpZ668mvgga15naKbHu3eovVJPtqLEf+T0KQCJDCLzk73a5gb5Wtjzc3THzll4QTGIIYLhvxbrcApihJ0Z@lists.infradead.org
X-Gm-Message-State: AB4q+uHCOfyRThwZS5DFMx2coS/3GMCRPebTj6bsEflFyT4pxL2kcluF
	oyg8XHLd+Cb/D56fAelDWhiFEHzZEQm/dTh3W3VNRagcv3LlP8k8BaNjktIMUJe7WsmBDriiiXv
	TdPi+Bpv/8ICwHuSN/YAVzXWfWsNaarwUbdTyO6ytRL5HyYVP38QRGX4vJoQpe+JYPWJu5rgkkG
	aXQLbIvWv8XJ89ziGi
X-Gm-Gg: AZFdTZe4KU0zxyri5Si2IuqGTdO62jTP3NeBIDIP1pfRsr1elevmqTcrmkjB/CkQ8dE
	Hvoyd1Cz55L9EgzeOzU0JpxBMr2aNl1A9eLQQPByjxY/JF1Q1bvxbm8e51MdFDz5OsPmU16oSk1
	yTeWsbO+exyYJi87Ek29mCyy983unjRP09/oxQNgvQrTH9PdZEoYZHbutkumYvkuJDKplUXJI1g
	C6xNh2I7+P9OZVaGg5qhHwqKr7ZP9gXoWpHUWvB6IJ5Nv2KaAZRt3ElidztgByaVrReL4t6pfsy
	etgvEvNP9yGLYilD0A8rcxD2GVOgpfL+borc5wpuCzBgAmsadYx9zZUJSCeUxsgg57/vlnyOGYm
	xnlS6R9o/QmRVcxnATGVhd15aZSUbVGfd7NV6l2XaOeJzq/4tjZ62CRhhgkD5LYVg0zvucSrypb
	FRfANPrSMQw4YpeN1Xu86ynzAP7OOMhYKOUSW3k7mO0bP46BLWmAwdzLk3XEb2NKNRUrohaKbIN
	orYnFyWSkOX
X-Received: by 2002:ac2:568b:0:b0:5c3:480c:9908 with SMTP id 2adb3069b0e04-5c55ac81defmr582762e87.4.1797516575175;
        Thu, 17 Dec 2026 06:09:35 -0800 (PST)
X-Received: by 2002:ac2:568b:0:b0:5c3:480c:9908 with SMTP id 2adb3069b0e04-5c55ac81defmr582755e87.4.1797516574785;
        Thu, 17 Dec 2026 06:09:34 -0800 (PST)
Received: from localhost ([2001:67c:1560:8007::aac:c3b3])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c551f95c67sm837276e87.56.2026.12.17.06.09.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:09:34 -0800 (PST)
From: Krystian Kaniewski <krystian.kaniewski@canonical.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Michal Simek <michal.simek@amd.com>,
	Harini T <harini.t@amd.com>,
	Tomas Melin <tomas.melin@vaisala.com>,
	linux-rtc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: zynqmp: reprogram an implausible calibration at probe
Date: Thu, 17 Dec 2026 15:09:31 +0100
Message-ID: <20261217140933.3599389-1-krystian.kaniewski@canonical.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217140502e89a3e11@mail.local>
References: <20261217115204.3539127-1-krystian.kaniewski@canonical.com> <2026121713091867da8df0@mail.local> <20261217133733.3580666-1-krystian.kaniewski@canonical.com> <20261217140502e89a3e11@mail.local>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_060938_737646_2EC7AC5C 
X-CRM114-Status: GOOD (  11.02  )
X-Spam-Score: -5.4 (-----)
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 03:05:02PM +0100, Alexandre Belloni wrote:
> My answer there is just fix userspace so it actually sets the offset
> properly. There is nothing board specific here which was a very
> important part of the userspace interface design.. Chrony even gives you
> the correct value to put in the file so a very simple shell script is
> enough.

Fair enough, I'll handle it in userspace then. Thanks for the review.

Krystian

