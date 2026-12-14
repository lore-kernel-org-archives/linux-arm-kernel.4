Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0619606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dNVfK3TK;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=F2s8uiy6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:Subject:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IY2RZzrwUtuXCMstIMXSa7mR1T8n6WI0FjnZd7BWD5A=; b=dNVfK3TKsC7wzF
	LQJUh+m7Jn6VdXhJevCI1RGqP9J/o9NDyF8LSieBZKlojLGZEVKbq9IDYtdJKloCcPXHRtHZY5B9J
	Mlla6yhHF8i5UfHQAt6s6CA3GYy/xajAQRNV6jD8JYc1BeBth67b0Bj2EhaER+p0NuJcKsDlGV0Jk
	J8oqQUF/q9zDcFlXnJQM4gl6UUOgMV6LbdYGfkB+jb75ueuixRfN8+DV/U8kmUuPjOxCZSz5gCHal
	3TL34zp3WOhlo8QVCwmv6vXKCFYQZ/GMkaP+KZhWRIhJJ/+OMPp863Pt7j/K7uARdIVoFnXU760NT
	kKD4SxUa5nfgvf59Bb0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8j9-000000089cA-1zvM;
	Mon, 14 Dec 2026 16:16:39 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8j6-000000089bO-29WV
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:16:38 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c55ca0025c1so646554066b.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 08:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797264993; x=1797869793; darn=lists.infradead.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IY2RZzrwUtuXCMstIMXSa7mR1T8n6WI0FjnZd7BWD5A=;
        b=F2s8uiy6kMpPREZOHE3Fde6dJHu3JRgw0HP2ddQIhrJJPGRREDY19JgCr8NJtcRprV
         +YxJXJXsPe7JBFPSoPX9yWeXom9moi76tXUg8Gvj2I0zFfCuqAAxDuiXHFuhiOiRnMST
         CY/dqqsgWEf5/qTCHafkCsJk3139P59ycD073iAqzxndpcL0F1B+yTVR7Vmt1/X7pIL0
         rbS3zEkCgx3n2SMG09Vs49l6imeHOS3NcnjgHZBJr88hkjILEAyUZ5zasjQ1lOIg3OYr
         yf9JS5/z+MMM5uFDHXDDUkGtCG+wEHliTyAwo1xuLszid7SF2V8c45CSGxqJsthzGi7w
         koZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264993; x=1797869793;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IY2RZzrwUtuXCMstIMXSa7mR1T8n6WI0FjnZd7BWD5A=;
        b=V/KlKXoZZ3pvaxcgsKqeLoFzbL83khVRQ3LN+MbeDvZ0pvDZkRHYjf4yki8E8PQJCq
         DDbNVUuE4gAu3Da7pU7dkUNm1AO3HX5IV4lKUfLNWrJ7yhmWGhPpPDeEsFUet11It0ob
         gpcLJyVRq0VLk3b5ypRvm6abPyLeFTW3qg0N33UQk344dW7fVMsoSfKqAUXe+tHV1YFW
         +XnPOIojYYiMA4c7USJXpoZnQVuEk2DbZrqlYMHamxF2UsB3TsgLsNnuUIf84DQz5gBa
         SvpG5cvFYaP632Qn9uIl28WSomT/1bMdnY2a7o11i5MF+/s3XF+6qabcLt0rE6Tue207
         dqBQ==
X-Forwarded-Encrypted: i=1; AL+hErEXgauqs+nPxBMkP6tZMYlGBShTwO3BS9UBCr69HwhpIo6cDkGNhNVvHcdRZJm4M1ThWJI2Lujnxx0N2G6zBHlp@lists.infradead.org
X-Gm-Message-State: APuU4Z/rMYclESe4deiaAZa2wd5VueG4yb5xhxL6pY350QoGOaRBdlnD
	S903f68vgGi27o1iLDyVOdC2JaKSoVXxtiXNLj9PBRS6Y/4pcvPmXHp+VPnvvJwf6V8=
X-Gm-Gg: AZFdTZf3LOTRPLniDlRnb4if3emY5p7UntjLiMeUrbYk8lZgvP2Wbuuy61AqKF5qSYn
	9uVmStfY4+XZFDTL19jhzqHvaQh5VTnV+fMLKbvc9Bgi2+ScrogVqVnAoigSEHUZOjlwl5lV4Br
	tbdKBipP9DXrbxjgzqW7+OwPzvlEn9p4WxMKreIEwl49iudwcwDlnKIQwIbmNZjpPPilXEzbQDD
	ng39rtY2hdqtBJc/XTLBkleLLwpb21MGQMfz/+rovEcxsmUr443Jr1l9oE7w8toX6jMXi8f1M4S
	GyYaZRvorESlVJRmcj84PbKDkUUVOrOOmuTJj1px/ImGy3f3gHpxUIpqF3BASsszZy+5h3VRyn4
	Pis/lRe8DAAvJw93wkj/AuXuke+tEUm/PtaeSeIgRI+A+lS6oslf7w2mI019IXcIM1GeDiQdj1A
	UjIBl5gMYk1/LrghHSn6Uet/fEHJ93U+7VbXJkUTUPzUXWBqqGOTHhQRJSex6gzstoSkpMHQuDO
	wbDeK7/50aUENAuCJlDodCj/XvkJ+OzSDvAAORkuTyowi6Zl3IJIEeePd5iPk1fJmu/jcdUER/u
	Vvf09B/+Woa6sGF7CV+7c5DPvX3m0qpNB1mEtBwbRe58JbDm8QtbgwbK4ueR2DqcXNmFm4WcqMq
	2VxF2DxpCKa60fNQT6HQ=
X-Received: by 2002:a17:907:1c84:b0:c55:410f:73a8 with SMTP id a640c23a62f3a-c55f38642cfmr433787166b.13.1797264993302;
        Mon, 14 Dec 2026 08:16:33 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017fcf6dsm198621166b.72.2026.12.14.08.16.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 08:16:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 17:16:32 +0100
Message-Id: <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>
Cc: <linux-arm-msm@vger.kernel.org>, <iommu@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for
 instances on MSM8974
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>,
 "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>, "Joerg Roedel
 (AMD)" <joro@8bytes.org>, "Will Deacon" <will@kernel.org>, "Robin Murphy"
 <robin.murphy@arm.com>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Konrad Dybcio" <konradybcio@kernel.org>, "Rob Clark"
 <robin.clark@oss.qualcomm.com>, "Bjorn Andersson" <andersson@kernel.org>,
 "Luca Weiss" <luca.weiss@fairphone.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com> <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com>
In-Reply-To: <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_081636_653882_67117C3E 
X-CRM114-Status: GOOD (  16.13  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Oct 15, 2026 at 9:59 PM CEST, Micha=C5=82 Szczepaniak wrote:
> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>
>> Qualcomm MSM8974 platform has five SMMU instances, used by display, GPU,
>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU v1
>
> Hi Dmitry,
>
> sorry to barge in but I just wanted to let you know that I=C2=A0
> gave this series a try on the Motorola Moto X 2014 (victara,
> MSM8974PRO-AC, PM8941 + PM8841) on top of v7.3-rc7 with the
> msm8974-mainline patches and "clk: qcom: mmcc-msm8974: add
> GENPD_FLAG_NO_STAY_ON".
>
> Display (command mode panel) works through the MDP IOMMU. The GPU
> works too: the Sailfish OS compositor renders on freedreno (Mesa
> 25.1.8) through the GPU IOMMU, and I don't see the reboot reported
> on FP2. I tried 3D acceleration, and it works without issues.

Could you please share your kernel branch, .config and kernel cmdline?

Even trying on exactly v7.3-rc7 with the changes I hit the same issue

[   63.961164] msm_mdp fd900100.display-controller: [drm:adreno_request_fw =
[msm]] loaded qcom/a330_pm4.fw from new location
[   63.963249] msm_mdp fd900100.display-controller: [drm:adreno_request_fw =
[msm]] loaded qcom/a330_pfp.fw from new location
[   64.963997] [drm:adreno_idle [msm]] *ERROR* 03030002: timeout waiting to=
 drain ringbuffer 0 rptr/wptr =3D 20/12
(and then many many kernel errors on screen, but USB is already dead
apparently)

I'm essentially on a branch with these commits:


* ARM: dts: qcom: msm8974: add MDSS reset
* clk: qcom: mmcc-msm8974: add GENPD_FLAG_NO_STAY_ON

* dt-bindings: iommu: qcom,iommu: document the MSM8974 IOMMUs
* iommu: arm-smmu: add global register definitions used by the QSMMU
* iommu: qcom_iommu: extract context bank programming into a helper
* iommu: qcom_iommu: support the short-descriptor pagetable format
* iommu: qcom_iommu: handle the SMMU global register space
* iommu: qcom_iommu: support non-TZ-managed instances
* iommu: qcom_iommu: restore context bank state after power collapse
* iommu: qcom_iommu: halt the micro-MMU while programming context banks
* iommu: qcom_iommu: allow faulting transactions to terminate
* iommu: qcom_iommu: program BFP (prefetch) settings
* iommu: qcom_iommu: add the MSM8974 instances
* ARM: dts: qcom: msm8974: add the IOMMUs

Kernel cmdline being "cma=3D256m console=3Dtty0"

@Dmitry: I still need to try your suggestion... didn't have much time
for this platform lately :(

Regards
Luca

>
> Hope that helps!
>
> Thanks,
> Micha=C5=82



