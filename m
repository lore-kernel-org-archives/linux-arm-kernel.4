Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F129960A3823
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jgu7JmF8;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=KREwcBDh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:Subject:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kt06A0MH+qfG9ZvKxjypQZh5+ddUmNw+wBhAmL1WFHU=; b=jgu7JmF8CGzLGH
	PvA5Fbx9DsWTLjJzJIHQRYFHsTAvqGT4StqSZQjLyjnNvpbsgdJiEoMXVVA6X2AFapHMuqqrlzdGB
	Iqw0Zzl4BnvFMWxrrvVmne1fQ2dSOylHr1+BOyJnko/RFtOQt8wJV4vq1XIBlUGpjy/Km7F72BFxe
	czq46ms8EWFioTwbpJWSHzQsnPeWKueSKSu0MDqETn+O5niIQubTkYPYBy3KKS7MWRvIz2vvqsC5q
	1xsGCD9UPak+71BdjPqNOfkexc7lawAD8vawHh3TFi31pnKvTVEkoWTsVzsz9TDoTcyrfRNHlvVRC
	9HKvLT3eM+YV20WGihIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkum-0000000D31j-3thb;
	Wed, 16 Dec 2026 09:03:12 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkuj-0000000D311-34eW
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:03:11 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c55abbe80d3so128933966b.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797411787; x=1798016587; darn=lists.infradead.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kt06A0MH+qfG9ZvKxjypQZh5+ddUmNw+wBhAmL1WFHU=;
        b=KREwcBDhhQalcVr0yCduhqfb2wYVMsskkwfgxi5IaXrNmZToipzb1X1k6d1nMZaxs6
         MmA1/FfOIpKHOlrQeM+64HnKvA37bTxitFfjGrFuRBbFA+ZSjfLthavc9o3433E7UKnd
         iexN3lytAAbg/SaZlzx9gZs+bjsv7R0TANPK1SPCzAS4O7viqA5FB6rJEvqxNBfMFLmF
         W/YgBnJjVE/SPK7jeE1+Ky1mg/LBx4Gyifw8mhKEYw6dGHZjDSNW7MYceLg2WnWj5JCN
         DLtIkAF/0vFaFyzB89+IzGE1C0qsVP9EZy/Fm/bqonbebk0N8e/x3+i4+I2EoYOlT92E
         NSHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411787; x=1798016587;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kt06A0MH+qfG9ZvKxjypQZh5+ddUmNw+wBhAmL1WFHU=;
        b=LPeiMoFV+8PPUCretYZpqAQ/zPPyA3a3DATl1kXNSYjVkvjFSPZDJYe9IDHJ5FH6oQ
         IZoBXhEDKKQBkH8Lx+homzIS60R2M3nX5Q0Sw9f83dk0wfhiatafATnSZHqW8PCY9igC
         zZa0Aiuw72DB/VYBSdCzyuqU3VgAj4HtuikY2TDbjdLab9qyE62x9mlhPpqKdRTJRg7k
         HKtS8xGHJcqlSCjO6dKdURvceJXKackt8TVoFeA26Qe+4eYnlNVj2gBi3yyf7p7CgiPo
         hz6pJ4WTmFYCVRs9gcyhNFbZp5zDJeoAWaLJOH2PfxksCsPOUiI3tENIjoB1lKSyomyU
         iB3g==
X-Forwarded-Encrypted: i=1; AL+hErFUamXIJET4Hd4t+7OlR2Hmaoy3fZaf1q4IqIGMUAQIs5v4dCDqAf4qyQ4s8AalK0EHDRVB402iyby9K1EJ9JgB@lists.infradead.org
X-Gm-Message-State: AB4q+uEd9PnC8XVDg/rQv5TvZTYHTlF0EAzMMZeK74o3qoT7Qr8gXFgT
	gJVt1ouf3Xl9S+eY6wSC4OFN9jkSKYV88KoqQ30kK2yV5MCYFfo0eJgpzMxdsmjGTUU=
X-Gm-Gg: AZFdTZcIcmYSPOXGV96b2R7ZOiI2X1MVYedSfvoPS54XhO6XzNwf6613V9noeNTTzO5
	wGkSTH2KsIv6RqBAM+JzOjU/D4h2iYr+IJ376+EZp9Ut2X2ZVUPearnwmlLmbwmHg/KPyW225v+
	AkYRb67dTjbiwT6nGVHTFznk6yvVUC+6We8P7C/U/NGa5tVXlYop2MW9l/ig9m7Sf4lwrSZ0Xk9
	DPBHZb459ucaCpPLuFRp9mCwQAn8j4PmkofMzMThW7P49wYYfugzTjAXvTXuMMDZv9/5nkXqkFH
	vspiV23bcoa7ja7tO6ioo5d1/9cV+q6sy/LxMwkO6aG2buaLHY7VazpRJ25XvPo26FX0HINFWfh
	IX2WIsXx8bGdlEsZIqELUV6b7Hi2dpephzJVwBOQ32Pf8MVVx99w/2fs64TaGcqsmdSRZ5lA0QH
	q2um2MRH+QfoELYvn/oWCB1y28hATfB7wSaExUg1DhQdfE3dgX0HB+t6SNyGJ2/Euz7W3jXxWQ3
	03pzMn5agjK1VzsoHEsIUTz+go0asBfkITQgLyD/q3v0mMi+K2+wzMTHesNE4A9X+bXs7j19fLy
	5UVG1xj0PuTbB55I1ITQcSZFMWSfeJ+CnhxYTeLkGVwfnf7b0wW3fnr1XpQH9BgJZN8NoKNSJnF
	5JGTwNiBArhr2tEGqwNi0GK2t/soLt/tkFeREV0eS
X-Received: by 2002:a17:906:4fce:b0:c51:9ab1:d1e8 with SMTP id a640c23a62f3a-c566e626aa7mr188778566b.47.1797411787100;
        Wed, 16 Dec 2026 01:03:07 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90830sm61102066b.14.2026.12.16.01.03.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:03:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 10:03:06 +0100
Message-Id: <DNM1AVCFG9V0.1LQ7HV18BSDOL@fairphone.com>
Cc: <linux-arm-msm@vger.kernel.org>, <iommu@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for
 instances on MSM8974
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Luca Weiss" <luca.weiss@fairphone.com>,
 =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>, "Dmitry
 Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>, "Joerg Roedel (AMD)"
 <joro@8bytes.org>, "Will Deacon" <will@kernel.org>, "Robin Murphy"
 <robin.murphy@arm.com>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Konrad Dybcio" <konradybcio@kernel.org>, "Rob Clark"
 <robin.clark@oss.qualcomm.com>, "Bjorn Andersson" <andersson@kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com> <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com> <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com> <DNKLFLCVV31F.12Q4E2JOYZZ07@fairphone.com>
In-Reply-To: <DNKLFLCVV31F.12Q4E2JOYZZ07@fairphone.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_010309_841939_310A6EAC 
X-CRM114-Status: GOOD (  18.56  )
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 14, 2026 at 5:24 PM CET, Luca Weiss wrote:
> On Mon Dec 14, 2026 at 5:16 PM CET, Luca Weiss wrote:
>> On Thu Oct 15, 2026 at 9:59 PM CEST, Micha=C5=82 Szczepaniak wrote:
>>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>>>
>>>> Qualcomm MSM8974 platform has five SMMU instances, used by display, GP=
U,
>>>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU v1
>>>
>>> Hi Dmitry,
>>>
>>> sorry to barge in but I just wanted to let you know that I=C2=A0
>>> gave this series a try on the Motorola Moto X 2014 (victara,
>>> MSM8974PRO-AC, PM8941 + PM8841) on top of v7.3-rc7 with the
>>> msm8974-mainline patches and "clk: qcom: mmcc-msm8974: add
>>> GENPD_FLAG_NO_STAY_ON".
>>>
>>> Display (command mode panel) works through the MDP IOMMU. The GPU
>>> works too: the Sailfish OS compositor renders on freedreno (Mesa
>>> 25.1.8) through the GPU IOMMU, and I don't see the reboot reported
>>> on FP2. I tried 3D acceleration, and it works without issues.
>>
>> Could you please share your kernel branch, .config and kernel cmdline?
>>
>> Even trying on exactly v7.3-rc7 with the changes I hit the same issue
>>
>> [   63.961164] msm_mdp fd900100.display-controller: [drm:adreno_request_=
fw [msm]] loaded qcom/a330_pm4.fw from new location
>> [   63.963249] msm_mdp fd900100.display-controller: [drm:adreno_request_=
fw [msm]] loaded qcom/a330_pfp.fw from new location
>> [   64.963997] [drm:adreno_idle [msm]] *ERROR* 03030002: timeout waiting=
 to drain ringbuffer 0 rptr/wptr =3D 20/12
>> (and then many many kernel errors on screen, but USB is already dead
>> apparently)
>>
>> I'm essentially on a branch with these commits:
>>
>>
>> * ARM: dts: qcom: msm8974: add MDSS reset
>> * clk: qcom: mmcc-msm8974: add GENPD_FLAG_NO_STAY_ON
>>
>> * dt-bindings: iommu: qcom,iommu: document the MSM8974 IOMMUs
>> * iommu: arm-smmu: add global register definitions used by the QSMMU
>> * iommu: qcom_iommu: extract context bank programming into a helper
>> * iommu: qcom_iommu: support the short-descriptor pagetable format
>> * iommu: qcom_iommu: handle the SMMU global register space
>> * iommu: qcom_iommu: support non-TZ-managed instances
>> * iommu: qcom_iommu: restore context bank state after power collapse
>> * iommu: qcom_iommu: halt the micro-MMU while programming context banks
>> * iommu: qcom_iommu: allow faulting transactions to terminate
>> * iommu: qcom_iommu: program BFP (prefetch) settings
>> * iommu: qcom_iommu: add the MSM8974 instances
>> * ARM: dts: qcom: msm8974: add the IOMMUs
>>
>> Kernel cmdline being "cma=3D256m console=3Dtty0"
>>
>> @Dmitry: I still need to try your suggestion... didn't have much time
>> for this platform lately :(
>
> Quick self-update: tried with this diff that I made a while ago and it
> works much much better! When starting up kmscube there's still a hang
> but after it works.

So I tried a bit more now, just oxili_gdsc is not enough but ".flags =3D
ALWAYS_ON," for oxilicx_gdsc (which also keeps oxili_gdsc on since
that's the parent) is what's making it work (with that initial hang, but
still)!

Dmitry, any clue what a proper fix would be?

Regards
Luca

