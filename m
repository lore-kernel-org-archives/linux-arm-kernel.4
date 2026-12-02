Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29CB3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 09:19:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EeENcBfi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gzgAwcye
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2WfkqifdLm1DORBeEQZJeTsav7u8aZ9ngJbAjTovy0U=; b=EeENcBfiRZnkil
	d/f7gaMtksVFpokKHDf03gzv66n23XRDavRNdUt50TyFRt3ZNGn4IVhSskZ4rlKzNdePXfcD8SIVT
	8oNG8utUbTbs3SaTr87ApU6fV9Yvi4LqrBONqbWFTIfOOMKC0EFSyEq+YdYzaxJ2YQv8BSxSijUEM
	wWZOxHZmBMSZ2m9ykK2PucgR2EAzBZUmpVtqNq7ZGy1fTTiB3T86SDr1YGb1jsrhJdMPSZTWjXwKl
	UH+pR87t8JeLVARAaldm14l55IMwoDp5YxcgkwSouLi20DaiMqrefRfXsopXJG5wTbdXMytbamiyF
	LFfhb4A05K3A49pJeicw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgUy-0000000AnaH-0kOx;
	Wed, 02 Dec 2026 09:19:36 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgUu-0000000AnZg-3qwc
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 09:19:34 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so18225785e9.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 01:19:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796203170; x=1796807970; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2WfkqifdLm1DORBeEQZJeTsav7u8aZ9ngJbAjTovy0U=;
        b=gzgAwcyey/EVaMjnCuuz9oBRNAVE+ZXjxPleyjxR8aDt3bKSE70CqVrjXo8In2dyc9
         k2q8P7/4NwAJ+mb4Vys4goadhxjZzcVB3QiARR3N50X8S8iq98BBvh6xiNmEwVZRmLhD
         siRmhFUnQNJgekQgbK/3F4sT+0mrZNzeoPdbiqYngNVa2of/Or5iSCJEMFwEGGroaKNx
         02+DnyILSjS/91V3CpMK2CjKmHdNXu58rLS3/JBTl/if+0JRHKJhgpJAyaGJ6alzAvni
         eXHlFZEycLkBFujA0hmyAPxhxOx1g4tZnYkzW0cf+EWMvM3jwS2cZsDqj2i+L00oKj1w
         7Mcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203170; x=1796807970;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2WfkqifdLm1DORBeEQZJeTsav7u8aZ9ngJbAjTovy0U=;
        b=cyHFD7Da34vEmS6f3hC+rd4ol+4bbEoxBAhvGrqIGbAWcejd7LCg/Vui+6mnA9y4K1
         GzKkatTM2uOG0n7yZfdTMlV02Z5Fzj5ad97cyP2SrDbFD/EYxzq3Ikj8fcbDfrkXv3yh
         M5xI5i29lnEh169zH9ZvyH3kr2xNESYJFQGYt+At3K0hKymrm5NLnKLuzdQIMDBAtDm8
         gsSEzbKOJY8AcWcS3X1NOssuVAAQhiwNxELGCV59PzGpnWAY4rYuZZu6rap5d5sleJo5
         hOng4Iza+6NmenNkBcIzvWAdIp5JH2lCsv4bpb2a0RoYoyfEzZCP5COgj6+9YfctOm7x
         83fw==
X-Forwarded-Encrypted: i=1; AL+hErEpRqoe/GwbnkDfss7s78X+9Y7HVFGQu3z7hBdctHdBlPimx9t9cVZhZfWWzYXFgz2NdIfLPasoUU4sNetjJoE4@lists.infradead.org
X-Gm-Message-State: APuU4Z/77QkMs6DaxzKDy8TcuMDTUgFSrYokazRIFqwUnm1hY1VfTu7y
	YOH5FNrV0leUzcO053thXoj5Mw6NiYD90hWDgU1cOIGhkFVOcthl/XdhrWx5dA==
X-Gm-Gg: AZFdTZefPXr9RtD+uGEk/l1uhqpIdK8L2T5w2IboEaTV/07J5rpVNdvv0kZUvHP9ZRb
	p83dg5PKl2I9vghV5yXKjOaoj3fYIrvSyJLsTVAr+214iVg9ymiKuSfBKRe2FDZ9hTpTaRnLGHM
	0zYkQIbZqAwhvFeyvphgQ/l5WMI1XrFatA7zdK0xA7Ojla+oNpEEkMf+RQYx+G5n+fOaDekBo1/
	D0hKKMPyyTJp/LpwtQ7VR2xN3qNxhFTNXKtXrU+mKg2Fa8+rRZ+jrMr7rue0WGaiIVuxQLgcTLT
	xEUcey5hEM6EDQludFh87vENWmbvHJwGhiZx5ScgxLDV8beY8ZuZq6/2qTm5YZWgewCK4TuwSc7
	UCmG6CgX+SIE8zjjGuSrxqN1Xu43kuRXTlhikgWNlhZ4CB1tchVPST29vHqkcr6RuKd5g54ENG1
	Gop73+4ICDYdhNrw1RKVuLj+1OzElKBI/jUHl3/76qTIiEMRdhHfCR3BbB9eI7wg6Ny/EOPvBH6
	yHcCZvBkXJBwXX1b46uuLZCuW90guez0xMO5Ed5Fv8BQNg9TAt4qshGqiPj54oJZ/HpSD/K/rrn
	2FtHVG6gsivjrUQbmW/ujdBaNNGXnqUPX7EuItDZz+zxdMdvfDIgJxMr4xVS7YPtXyMN/06R7nC
	Eox0Y+HQOwMjdC6U=
X-Received: by 2002:a05:600c:16c9:b0:4bb:7ad9:311d with SMTP id 5b1f17b1804b1-4bb861692a1mr587923005e9.19.1796203170468;
        Wed, 02 Dec 2026 01:19:30 -0800 (PST)
Received: from [192.168.15.3] (83.8.143.7.ipv4.supernova.orange.pl. [83.8.143.7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b5f6sm71168029f8f.34.2026.12.02.01.19.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:19:30 -0800 (PST)
Message-ID: <8680adbd-59ec-4c43-8336-971923ef1f4b@gmail.com>
Date: Wed, 2 Dec 2026 10:19:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 08/22] ARM: dts: BCM5301X: phicomm-k3: specify switch
To: Rosen Penev <rosenp@gmail.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Hauke Mehrtens <hauke@hauke-m.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org
References: <20261121002603.25254-1-rosenp@gmail.com>
 <20261121002603.25254-9-rosenp@gmail.com>
Content-Language: en-US
From: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>
In-Reply-To: <20261121002603.25254-9-rosenp@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_011932_980304_5CE1C7B2 
X-CRM114-Status: GOOD (  16.56  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

W dniu 21.11.2026 o 01:25, Rosen Penev pisze:
> bcm-ns.dtsi specifies a default layout that is not correct for the
> K3, which has three LAN ports and a WAN port on switch ports 0-3.

bcm-ns.dtsi doesn't say anything about amount of LAN/WAN ports. I don't what part of bcm-ns.dtsi switch description is incorrect for K3.


 > Port 4> is unused, so disable it. Also allows setting the WAN MAC address
> properly.
> 
> The port mapping is taken from OpenWrt.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---
>   .../boot/dts/broadcom/bcm47094-phicomm-k3.dts | 37 +++++++++++++++++++
>   1 file changed, 37 insertions(+)
> 
> diff --git a/arch/arm/boot/dts/broadcom/bcm47094-phicomm-k3.dts b/arch/arm/boot/dts/broadcom/bcm47094-phicomm-k3.dts
> index 5b9250976f13..018faf90fd4d 100644
> --- a/arch/arm/boot/dts/broadcom/bcm47094-phicomm-k3.dts
> +++ b/arch/arm/boot/dts/broadcom/bcm47094-phicomm-k3.dts
> @@ -52,6 +52,43 @@ &gmac2 {
>   	nvmem-cell-names = "mac-address";
>   };
>   
> +&srab {
> +	status = "okay";
> +
> +	ports {
> +		port@0 {
> +			label = "lan1";
> +		};
> +
> +		port@1 {
> +			label = "lan2";
> +		};
> +
> +		port@2 {
> +			label = "lan3";
> +		};
> +
> +		port@3 {
> +			label = "wan";
> +
> +			nvmem-cells = <&et0macaddr 1>;
> +			nvmem-cell-names = "mac-address";
> +		};
> +
> +		port@4 {
> +			status = "disabled";
> +		};
> +
> +		port@5 {
> +			status = "disabled";
> +		};
> +
> +		port@7 {
> +			status = "disabled";
> +		};
> +	};
> +};
> +
>   &nandcs {
>   	partitions {
>   		compatible = "fixed-partitions";


