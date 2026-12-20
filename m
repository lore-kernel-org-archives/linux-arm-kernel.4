Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57DF9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 16:06:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jkk6fs/U;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GI537Ckz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9AMNTkYYsoq6QxRlHgPy2e295xrxAOc1jPnSZ7dxB2g=; b=Jkk6fs/Ur4rngd
	oO+tB2kWhMN1RRXc1Te7kXz89W6MCzh+1N1YKOSWkIYlEKaA0wE3VVW1LwLxHeuZJhymwXB6vLtIe
	6Qt2T+tlASOtd2uPJYu0jPfytl9HBbQ6+ZhZook4sHyUcdUl1piovH9W50G9FCyK3rHEd3ps+vsj+
	Nwbw8o6NNgORB1nLWV+Wn6p+lPmV+MbO7V7kkrmhJAz4szUjH5rPKqXLNksXY7pwdCc67rM4/ooEg
	hQGUyS7BheOtSJUdpHmI546WqtQcfBeojwYBg1d3ygXQoOUFHT3vJW516wCN46v3mZw4oizpT3Bga
	/vCtsa+YSuu0G0h+n/+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJQD-00000006WWW-3wet;
	Sun, 20 Dec 2026 16:06:05 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJQA-00000006WVj-48BO
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 16:06:04 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bd8323bf3fso3311485e9.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 08:06:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797782761; x=1798387561; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9AMNTkYYsoq6QxRlHgPy2e295xrxAOc1jPnSZ7dxB2g=;
        b=GI537CkzUOmtpKq5Kny1qfWWOSqRZ+J/jDZILw50jYSVS9n6XELfCHxjCwIfmuAV03
         8hVpjLv+wJdgXPuLOJ2UDzgGmRSlnDm0GNNnGDGImhW7NJBC4Hcr49HkBdnlBZgtCcQV
         0PRQYOaN1IoaxJ2PRIwSUKrWXJmoLvVM6BwNXrdi7Q5oy9mR5Uc5+SYKULIz77zIuADK
         XJ5B+6KY46smI0HtImY5frbfIkuQNvWTmQNF7KsjbZ5FGHenAZ0ppElZGCCELw8zBl6U
         5Tljkk9LqS557tDOPpDLBClGsLhJRbAauW2NCLGkQoN5QlTbvPqdLXdMPNumi1lSzYm9
         /qdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782761; x=1798387561;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9AMNTkYYsoq6QxRlHgPy2e295xrxAOc1jPnSZ7dxB2g=;
        b=C8b7hckDwdKCBAGla0hzKuOdzfEGFZJsZdnGXH8CFeF7/vaUU+tuhNvgleJ4j9TMs4
         cFCA3aHkdYUaL0VukZKOxGuKcHaB/Zzx3iiyXJfF4MYgLX7MAld5e2VzZ6cdAJWQWzno
         3TVM1PetkpoEaC4mfxU6pgFMkgPbZVEYOTSF2rgo1j/2RhZAuBCP3ZPWQO0F1AVHqgOq
         EmHp9TQzQpZORN1KZGOeQpHCwnI2aGQpXOOnVh/GRw8FaIlsOyYMDfWUzX4/A5LSym0f
         T6tt9iazLmLv5G4OH7mda6cXZbtTlXw1YSOYQZ6oiprcQhQsVNhu+ShQV6tMYTVcs6bd
         iYJA==
X-Forwarded-Encrypted: i=1; AL+hErEIjrfvW+AbEgSIOnXG3wYxzHWLu9cpSqCUticVXJya6dRtW50XgmgZvW2HYjcm55aFlo8YYavWHn8Md2YFgr/+@lists.infradead.org
X-Gm-Message-State: AB4q+uF09gusWGtYiawsjIyyfSZaLwNHLTg36/WFSncx+O2Jo+fwpSkl
	JbHxxLqrKDHUEvJh1q/UG9LiHAOjQPNaYGPFd0znbDWwz6evUlGCwNMQ
X-Gm-Gg: AZFdTZdvWfvLllfYXhpotJ6mDqdr9vCxvMz80MnbmljSL509Ou89xMHQduVS/CIVsp/
	Rx5jtwAyResT/OEN9cpieaoFWseeKlL6hs3bzgAATqKiszmDn4ykIUc60WSs8AF9+w8uLEG6hDN
	ZuHgpJvmeqHTRskXJm3DzUpg1f6Qpot20DSi1cG+2WiJquz3RZDSJr7zptG1Zg44ahNUwPDQtGJ
	FwUcJUTsJdRyZ+TKobGgXMAJeKhdxe533eVmdBtPUSVoppEZXaguaVftXdNqUHJemFRiIgRkLGd
	VpGaigPI2lZhqJaQk6E2e12SfWZAXAJeLt2qYD8tIKzA0QRhU46gjjMv8nqiyJeULqvkwWc5RWQ
	yfGPceJzC7UDsoV2mQCTu8pRYYpBOiWTSLgyjWx7V9Qu0VkTJ7d9v6EgEcyCGXzeRwKikUr9pkk
	uiyVut/t7PB3jU5PotTDVHAqvVBoMnWeJwjlrysfqohHfrOiGb9xleFht5TTxK7TtcWSy8vAVs5
	q+K5fcjV9HeiTwbUuW9y7lCvkd9jwrRvISOVHr+NKPEbmlE+thYu0K/Jq17Il7T2qYrqL1QE/25
	GMl7pgKkxsENwdh3XMsvCORmSRoMLmC1VImytv/lb8znyjzxu9wJJpJxg4o07NfK4KqbtnQB2SQ
	HmpGBq4iwgfDsprKguYmnERVJUVC8tDQ26iw=
X-Received: by 2002:adf:e007:0:20b0:4ef:88e1:cea2 with SMTP id ffacd0b85a97d-4ef88e1cf96mr3491307f8f.2.1797782760441;
        Sun, 20 Dec 2026 08:06:00 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd03dasm10251208f8f.55.2026.12.20.08.05.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:05:59 -0800 (PST)
Message-ID: <82057631-d47a-4d65-bcc3-08049c8b1d3a@gmail.com>
Date: Sun, 20 Dec 2026 18:05:56 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 00/23] arm64: dts: qcom: Add initial support for Camano
 and the OnePlus Nord CE 4
To: Aditya Choudhury <mail@inferno0230.in>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Jassi Brar <jassisinghbrar@gmail.com>, Srinivas Kandagatla
 <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>,
 Thara Gopinath <thara.gopinath@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>,
 Guru Das Srinagesh <linux@gurudas.dev>,
 Viresh Kumar <viresh.kumar@linaro.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, Krzysztof Kozlowski
 <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
 linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
 linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
 linux-mmc@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_080603_103223_6E9F21C7 
X-CRM114-Status: GOOD (  12.75  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Aditya,

I tested v3 on a second SM7550 phone, the Motorola Edge 50 Pro, with a
board file on top of camano.dtsi (not posted yet) and your clk v2,
pinctrl v4, rpmhpd, interconnect v2, remoteproc v2 and UFS binding v3
series, on next-20261210.

It boots to a full userspace from UFS. GCC, RPMh clocks, TCSR, TLMM, PDC,
SMMU, IPCC, AOSS, SPMI, SCM, GPI DMA, both BWMONs, cpufreq-hw and both
TSENS blocks probe, all eight CPUs come up, USB 2.0 works in peripheral
mode, the four remoteprocs boot, and suspend to RAM with an RTC wake-up
after 30 s resumes cleanly. I did not test perf, QCE or ICE.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro

Two things I ran into on this phone. Neither is a bug on the OnePlus:

1. Node labels. The Motorola bootloader applies a Gunyah device tree
   overlay at boot that targets the labels "firmware" and "arch_timer",
   and it refuses to start the kernel if they are missing. camano.dtsi
   has both nodes without a label. Could you add them?

	firmware: firmware {
	arch_timer: timer {

   The overlay also expects the SCM node to be named "qcom_scm"; I keep
   that part in my board file.

2. Reserved memory. The stock Motorola memory map differs from
   camano.dtsi in three places:
     - ADSP: 0x2400000 in size on Motorola, 0x2900000 in camano.dtsi
     - camera: at 0x9e600000 on Motorola, 0xa1b00000 in camano.dtsi
     - rmtfs: allocated dynamically on Motorola, fixed at 0xd4a80000 in
       camano.dtsi
   I override adsp_mem from the board file and that works, so nothing
   needs to change for me. I mention it because these three look like
   vendor choices rather than SoC properties.

The test setup and this report were prepared with the help of an AI
coding assistant (Claude); the results are from the device.

