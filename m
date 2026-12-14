Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFDE4606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:24:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u6cydu5X;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iL0b9FZV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Sz8lYFIiAYnD7tvQOLOvJDZeK3etDjdgbnuai/u0L3E=; b=u6cydu5XsQ8C6t
	yUgP3T2t8ARBTPN5rHqorD1UWRNbf4v+mX32IAkolBsLIa2QN1WgQMyzgVvFkRQYLwcdOx3ugky6M
	becQds7ipmMkPe/fx5muoqy/sgvZu05w6up1ASuKmABNHZIkOZv54/fAMwTZjObCZriACJk+9fAff
	nev4nBoSUAjdzrbtRhryHcL6U9r9TyTqZxeLLXtSLmJ7Cd8GcIcCX8JxgDcBk2Qak2S/or8nTkhbh
	1wZuZx5VPf+8boG+MpRDNSEyYyBq70XKQ+7bCVPUHpj1zqZfDm0Qp/KDQoagcreTUoqebef51w1Ym
	+6q9NuYMDFRLNSM92UMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8qU-00000008B63-2zLz;
	Mon, 14 Dec 2026 16:24:14 +0000
Received: from mail-lf1-x129.google.com ([2a00:1450:4864:20::129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8qS-00000008B5T-0qCL
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:24:13 +0000
Received: by mail-lf1-x129.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso4127483e87.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 08:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797265450; x=1797870250; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sz8lYFIiAYnD7tvQOLOvJDZeK3etDjdgbnuai/u0L3E=;
        b=iL0b9FZVrFj1bORZuc35854rkWVr79rrGI6Sg6NMeXCn6nuZLTuO9jWChlOFyjTpzY
         OIorz7mlqbM/IvJh5M0xBtpbJ+VxkpsBKKBAteOm3XzQUXrRRddnB97j4kfNsIvxmR+n
         ugEvw3ppUBhyZleqTMfH5yGUbqwwube5d+blJeF2m/Mj/KUz2oQfYWEK0iZ4PXo+OVHH
         nOjn7vwN3gp9xViwFRC5ikfMWFA9HuW95QGLwVdcnI75YW1HamcOmzjtuRWuF8U/sPmc
         wticnCvKJPujjDojcn4GrDbrWXZedsSC9+yDbuHHbTRKOItSgmoKZ/cdMTU8+fUFq9O7
         QVJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265450; x=1797870250;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sz8lYFIiAYnD7tvQOLOvJDZeK3etDjdgbnuai/u0L3E=;
        b=sIMEOYzMM+sYOShHs8+OHHINHdtKjcgwzIz3ZQ6xBKSmnb1FxE5A0MSiJM8PUmD4ay
         6FaB8QQ4Qq1b8IszNhuGYmS6UG/gw5B/i/R2uOEZsH1j2IqeQsELkxSf0cA/U5G8PL7T
         sVFAgYAdYKt84NtCUzwgZHSdPxIHqIJWTnHhF/0U1ZZZ2nhFdCwOEWN4NmdAU9UeujXt
         HD8nBBVZCp1bSnkqjP1Vbco4YxQaPSpKyH03MGWsw5KKbqItT729Ux3hkkxeYUlM9R0U
         veOsbg7DU2xuJizYm1YtSb70KQ/K6dPhcyf8cwUdJm+7GWHcX33uORd8HcN7SztgSXxm
         rZFw==
X-Forwarded-Encrypted: i=1; AL+hErFqxdEFrrZMdoS2ZNQkhZZt762/d8IYhkYWpJTSFC5/BrPVI18ssO0W/2stBRcWAHepJnQJvyN+mDEGe+d/NP95@lists.infradead.org
X-Gm-Message-State: AB4q+uEjwp91SAAXi7+47B5h18+OhdT3lKQwfWwcEsmrh4SJMieRpuVZ
	F0kkzO0FeqC7JV6xi5LQ77eiGaY5cE7D0y/52qJJpDSZ++DQjDPyl+lE
X-Gm-Gg: AZFdTZcXiABbKpn12CtOcZ79myIPB92aK07Cf63axrxfjragKnuMI4gT6KueN+ieimc
	p4HuontbPzN6dil2WvcBVKBPDnqNt+1uhVvbwrfD2cxkxFdEu32W1lBySSzZNFpfko8iAv1cwOR
	mHMdDWbbUXtAxNWN93zuWqkWoae07uFUeCTc7gJvWEkNX7wqs4ehBrpAzOie1w8uiuHMeOX4orP
	TJ8UcYwFxMUP15Ts4CXl85OrK5V4XfwXhymL3N52LdWbCKRnCnGMVYRzM5r6P0oGDEBT/9tRQP7
	HGTqlpm2V8Vt+cEPMjUdlw0/PwyxFDbYqAT5ebDe3beEMB6/L8DdVdkCN4iV35rz9W+M162FG4l
	tuWhgsZjHqUTJzePl95XNAMq3FY+5dWNloZVPyhRPRnwy0nXW7RwVOSaSGhgLyJ7tbgUQu/gmRo
	P1GOgAaUBizatJgp3XHyxFRA6zhr4zddo990BqXsWW8XjkP1hxZBk1g4tWvcQqtGtgFD4gWVcb7
	xlShb6lHX7/kDuXb2k0Ee4mvO4Ex09jSZ6UnJw0JSBhXi3AvyhxC/+bpOMDrlerS5UbKSc5Mv4M
	/03Rl2DafiWYZ2TBu4K5iV4nVqosn2LAJX5VkH0wzVQ=
X-Received: by 2002:a05:6512:b1d:b0:5c3:a100:52ff with SMTP id 2adb3069b0e04-5c51892096bmr1949046e87.26.1797265449590;
        Mon, 14 Dec 2026 08:24:09 -0800 (PST)
Received: from [192.168.69.3] ([91.189.216.255])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd1277sm1457584e87.54.2026.12.14.08.24.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 08:24:09 -0800 (PST)
Message-ID: <e995f56b-cd5b-42f2-9b4c-55be538758c8@gmail.com>
Date: Mon, 14 Dec 2026 17:24:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for instances
 on MSM8974
To: Luca Weiss <luca.weiss@fairphone.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com>
 <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>
Content-Language: pl-PL, en-US
From: =?UTF-8?Q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
In-Reply-To: <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_082412_286657_94EF5E46 
X-CRM114-Status: GOOD (  20.93  )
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
X-Spam-Status: No, score=-9.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 14/12/2026 17:16, Luca Weiss wrote:
> On Thu Oct 15, 2026 at 9:59 PM CEST, Michał Szczepaniak wrote:
>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>>
>>> Qualcomm MSM8974 platform has five SMMU instances, used by display, GPU,
>>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU v1
>> Hi Dmitry,
>>
>> sorry to barge in but I just wanted to let you know that I
>> gave this series a try on the Motorola Moto X 2014 (victara,
>> MSM8974PRO-AC, PM8941 + PM8841) on top of v7.3-rc7 with the
>> msm8974-mainline patches and "clk: qcom: mmcc-msm8974: add
>> GENPD_FLAG_NO_STAY_ON".
>>
>> Display (command mode panel) works through the MDP IOMMU. The GPU
>> works too: the Sailfish OS compositor renders on freedreno (Mesa
>> 25.1.8) through the GPU IOMMU, and I don't see the reboot reported
>> on FP2. I tried 3D acceleration, and it works without issues.
> Could you please share your kernel branch, .config and kernel cmdline?
>
> Even trying on exactly v7.3-rc7 with the changes I hit the same issue
>
> [   63.961164] msm_mdp fd900100.display-controller: [drm:adreno_request_fw [msm]] loaded qcom/a330_pm4.fw from new location
> [   63.963249] msm_mdp fd900100.display-controller: [drm:adreno_request_fw [msm]] loaded qcom/a330_pfp.fw from new location
> [   64.963997] [drm:adreno_idle [msm]] *ERROR* 03030002: timeout waiting to drain ringbuffer 0 rptr/wptr = 20/12
> (and then many many kernel errors on screen, but USB is already dead
> apparently)
>
> I'm essentially on a branch with these commits:
>
>
> * ARM: dts: qcom: msm8974: add MDSS reset
> * clk: qcom: mmcc-msm8974: add GENPD_FLAG_NO_STAY_ON
>
> * dt-bindings: iommu: qcom,iommu: document the MSM8974 IOMMUs
> * iommu: arm-smmu: add global register definitions used by the QSMMU
> * iommu: qcom_iommu: extract context bank programming into a helper
> * iommu: qcom_iommu: support the short-descriptor pagetable format
> * iommu: qcom_iommu: handle the SMMU global register space
> * iommu: qcom_iommu: support non-TZ-managed instances
> * iommu: qcom_iommu: restore context bank state after power collapse
> * iommu: qcom_iommu: halt the micro-MMU while programming context banks
> * iommu: qcom_iommu: allow faulting transactions to terminate
> * iommu: qcom_iommu: program BFP (prefetch) settings
> * iommu: qcom_iommu: add the MSM8974 instances
> * ARM: dts: qcom: msm8974: add the IOMMUs
>
> Kernel cmdline being "cma=256m console=tty0"
>
> @Dmitry: I still need to try your suggestion... didn't have much time
> for this platform lately :(
>
> Regards
> Luca
>
>> Hope that helps!
>>
>> Thanks,
>> Michał

Please bear in mind that my changes are entirely vibe coded because I'm 
way too stupid for this :) But hope it helps 
https://github.com/VerdandiTeam/victara-mainline-linux/tree/victara-7.3.3

Best regards
Michał



