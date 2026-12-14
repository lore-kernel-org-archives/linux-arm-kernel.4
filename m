Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B24606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SmXggC0C;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=O4pYmK+h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:Subject:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cxbZ1FoBIziW/pB75VJxWViVoPq5ysUzP2Qd+GzgB3A=; b=SmXggC0CFYH9G0
	13xCQwfdWRkO5FAbIP8oVDqLwBnKnk5Qb3tVDPIkf/kX1WasCO7vQ6n+R169mJQskCsOn+Rdts2yu
	e9wPYdPFoYJTNPFOwb7ErjrmS0noo8oEtPawnnHCkQKNny7XbqppERq6ecZO5/WLygoJ9dKvCXj5Z
	AcVajNHpULNdjnTDoHxgq3erOWYA/+vFFLb50WjB52rSJlfPMALgXV408znbrFW4xIcosXRhJY4To
	hw3z2PbrrBE/at3a+i+Thwi1DwTVuF5AUpzHwb/aatOy12UugasLwynpN5oAAlXuB4coAlY7UmRxj
	HRDOp8vnRmcFtB2820vQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8qf-00000008B9x-3S5Y;
	Mon, 14 Dec 2026 16:24:25 +0000
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8qd-00000008B8M-24IN
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:24:25 +0000
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso338637a12.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 08:24:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797265461; x=1797870261; darn=lists.infradead.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cxbZ1FoBIziW/pB75VJxWViVoPq5ysUzP2Qd+GzgB3A=;
        b=O4pYmK+h4qOPCIVMUlMbmLwXIi+rw/Gx8ge2lgZvyL8FYlit8wL3ZFKValnBypT2Bj
         9NDdBmoSyl2yLa3FM3jKyQlY0838ncUSV8QI4fx1v3ywlKsH2JfBG1bqaZHjfJygtQjv
         Ti1TZcbQaW09ZUpvxIYwtgdh/xWcXq+G456S4h5L9nYgQZmBhaoNTO1CCRSQomOGNMdf
         upECvXDTTlJ2/h4iT36+PboShdCVCjrhyUvGJCRiVTl0Qq1o6LGqTRa6YbTdlZMyGIbr
         lU/0l/qy2SiEw4b5phYyl8PcVKqAqmdYpTLFxULDlKPKXtKjh+lrcVqUUjkJbpbBU7Oe
         OkTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265461; x=1797870261;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cxbZ1FoBIziW/pB75VJxWViVoPq5ysUzP2Qd+GzgB3A=;
        b=cs+lZtHWulJhqXcyUUbexH3Dos+OyKIqiX3CakxzeJlzwqE6icuKqpWRs4vdZInFhY
         k42m4l712GHkqBAyDNIGdQvptNwiEMEVbBljwHN1cb6L/UicGkvdJH+4no6RM18WYNNF
         ZH2l0XayvdoCIhseqdSG9MMaOcMxW3pGoJZWQtVZqf7pMbWrSZg1mX712wPyhxENewQh
         I35QSp9ZwfE5JaddWU5L1ek13ZO0yaI1JAS4oOhcncObcXcu1/wOyCEqZE9D9X5yNfge
         h+pLQKFIelzvL6L123ifQj/FXO/UEoIWY95LtTPOZVPOTirhJ+WfwJ1anZdbOXN+oqGi
         ZMpQ==
X-Forwarded-Encrypted: i=1; AL+hErGfKAY8ilFyW7sy1oEGWYJFhuOEwAxSisk0CCFwv4NXrJqgEMaS3+Y17fgLFIn0z/UNeHo1wQcmzhzLg1iTidFh@lists.infradead.org
X-Gm-Message-State: AB4q+uEbSWwbYtDSDicJLujZy4kgAt0cRrGtu7G+Vq7Nf6dW9wQnrzo8
	+9+wnhJoydRotEb987MtLvy+vatylQSp1w7PeHrxOguey20MkBEOvJMl7Ks0T8xboDE=
X-Gm-Gg: AZFdTZeAO46zRD9pRJG3CU9AknqSKd/xbD/L95gvjb/jcId2e2xL+aDc+y/k/41i3DD
	z16TxsFsBmSZfVzQHK36BTnIx0jwjkscVdak6NPjxJ2PnFzoitoxWLI2iKah9/7mlbiwI1Y68Ub
	SPtE/hTvojy73mL/376cMAiICdNQI0kNZ5gmSR2D05DTPQMh3ngOAOOI/cVwS7HT1Gn53h02by7
	puoND8zQsxkts5mPJI6fs2e08BmYHQEY+RjgTN1WXwl13wWVAexBT9P84E59+jiv8YKV+E8M9Am
	gWWi4r/7OYxPHxkFuDqB8clDrpEgdyZZo146ZuDVvyJIy8iRpjFOIKBM8FfyjVXRVu/eFSiOEyE
	EXjOLZhEyizk9KjW+6K7ouX6c+LdvNBgZLwbfSY5vHs/OTiiwd1aSkCpF4gN//BQOiI5FxcWr9q
	nWa9tLdziavdAtkGDcDpitnC6+KaA7qZq3PoPilprsMnQ4abKsw1Gfvge1DsmVKEwTrWshEjWFY
	5GBD6OYC+t9vRlTahkGo2gRmGPKuenJxw0OrAEnVfW0lJgfmg1LPTa4UNqzUC8i9s//J5jtclWB
	KlfekSrNNaqWgG2/Y3UN83hrKIvWQPJiZOdGdDR4T9keDyQXRmpDJT7iU0GUeKTPa0IBPJhQ7HT
	bBdmsBCUe8hjORkMa6tc=
X-Received: by 2002:a05:6402:3716:b0:6c7:30df:f58 with SMTP id 4fb4d7f45d1cf-6c7624021cfmr496592a12.7.1797265460310;
        Mon, 14 Dec 2026 08:24:20 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d5331dcsm2349255a12.18.2026.12.14.08.24.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 08:24:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 17:24:18 +0100
Message-Id: <DNKLFLCVV31F.12Q4E2JOYZZ07@fairphone.com>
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
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com> <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com> <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>
In-Reply-To: <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_082423_580453_98008584 
X-CRM114-Status: GOOD (  27.20  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 14, 2026 at 5:16 PM CET, Luca Weiss wrote:
> On Thu Oct 15, 2026 at 9:59 PM CEST, Micha=C5=82 Szczepaniak wrote:
>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>>
>>> Qualcomm MSM8974 platform has five SMMU instances, used by display, GPU=
,
>>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU v1
>>
>> Hi Dmitry,
>>
>> sorry to barge in but I just wanted to let you know that I=C2=A0
>> gave this series a try on the Motorola Moto X 2014 (victara,
>> MSM8974PRO-AC, PM8941 + PM8841) on top of v7.3-rc7 with the
>> msm8974-mainline patches and "clk: qcom: mmcc-msm8974: add
>> GENPD_FLAG_NO_STAY_ON".
>>
>> Display (command mode panel) works through the MDP IOMMU. The GPU
>> works too: the Sailfish OS compositor renders on freedreno (Mesa
>> 25.1.8) through the GPU IOMMU, and I don't see the reboot reported
>> on FP2. I tried 3D acceleration, and it works without issues.
>
> Could you please share your kernel branch, .config and kernel cmdline?
>
> Even trying on exactly v7.3-rc7 with the changes I hit the same issue
>
> [   63.961164] msm_mdp fd900100.display-controller: [drm:adreno_request_f=
w [msm]] loaded qcom/a330_pm4.fw from new location
> [   63.963249] msm_mdp fd900100.display-controller: [drm:adreno_request_f=
w [msm]] loaded qcom/a330_pfp.fw from new location
> [   64.963997] [drm:adreno_idle [msm]] *ERROR* 03030002: timeout waiting =
to drain ringbuffer 0 rptr/wptr =3D 20/12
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
> Kernel cmdline being "cma=3D256m console=3Dtty0"
>
> @Dmitry: I still need to try your suggestion... didn't have much time
> for this platform lately :(

Quick self-update: tried with this diff that I made a while ago and it
works much much better! When starting up kmscube there's still a hang
but after it works.

[   73.036926] msm_mdp fd900100.display-controller: [drm:adreno_request_fw =
[msm]] loaded qcom/a330_pm4.fw from new location
[   73.039219] msm_mdp fd900100.display-controller: [drm:adreno_request_fw =
[msm]] loaded qcom/a330_pfp.fw from new location
[   76.074606] msm_mdp fd900100.display-controller: [drm:hangcheck_handler =
[msm]] *ERROR* 03030002: hangcheck detected gpu lockup rb 0!
[   76.075349] msm_mdp fd900100.display-controller: [drm:hangcheck_handler =
[msm]] *ERROR* 03030002:     completed fence: 4294967041
[   76.075909] msm_mdp fd900100.display-controller: [drm:hangcheck_handler =
[msm]] *ERROR* 03030002:     submitted fence: 4294967042
[   76.076523] msm_mdp fd900100.display-controller: [drm:recover_worker [ms=
m]] *ERROR* 03030002: hangcheck recover!
[   76.077620] msm_mdp fd900100.display-controller: [drm:recover_worker [ms=
m]] *ERROR* 03030002: offending task: kmscube (kmscube)
[   76.080391] revision: 330 (03030002)
[   76.080516] rb 0: fence:    -254/-254
[   76.080630] rptr:     32
[   76.080722] rb wptr:  32
[   76.080811] CP_SCRATCH_REG0: 0
[   76.080908] CP_SCRATCH_REG1: 0
[   76.081005] CP_SCRATCH_REG2: 4294967041
[   76.081108] CP_SCRATCH_REG3: 0
[   76.081198] CP_SCRATCH_REG4: 0
[   76.081291] CP_SCRATCH_REG5: 0
[   76.081381] CP_SCRATCH_REG6: 0
[   76.081469] CP_SCRATCH_REG7: 0
[   77.074557] [drm:adreno_idle [msm]] *ERROR* 03030002: timeout waiting to=
 drain ringbuffer 0 rptr/wptr =3D 0/20


Rendered 0 frames in 2.910409 sec (0.000000 fps)
Rendered 113 frames in 2.000039 sec (56.498899 fps)
Rendered 227 frames in 4.000177 sec (56.747482 fps)
Rendered 341 frames in 6.000311 sec (56.830383 fps)
Rendered 455 frames in 8.000458 sec (56.871746 fps)
Rendered 569 frames in 10.000594 sec (56.896619 fps)

This behavior actually reminds me a lot of the IOMMU branch I had
somewhat working some years ago, every time kmscube starts, there's a
hang but after it works solid.

Regards
Luca

Diff I currently have - will try tomorrow or so to figure out which part
is the good part.

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974pro-fairphone-fp2.dts b/arc=
h/arm/boot/dts/qcom/qcom-msm8974pro-fairphone-fp2.dts
index 34c60437551a..130c35990972 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974pro-fairphone-fp2.dts
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974pro-fairphone-fp2.dts
@@ -84,6 +84,11 @@ vreg_vph_pwr: vreg-vph-pwr {
=20
 		regulator-always-on;
 	};
+
+	foo {
+		compatible =3D "foobar";
+		power-domains =3D <&rpmpd MSM8974_VDDGFX>;
+	};
 };
=20
 &blsp1_i2c2 {
diff --git a/drivers/clk/qcom/mmcc-msm8974.c b/drivers/clk/qcom/mmcc-msm897=
4.c
index b04885864baf..1a902230d138 100644
--- a/drivers/clk/qcom/mmcc-msm8974.c
+++ b/drivers/clk/qcom/mmcc-msm8974.c
@@ -2400,6 +2400,7 @@ static struct gdsc oxili_gdsc =3D {
 		.name =3D "oxili",
 	},
 	.pwrsts =3D PWRSTS_OFF_ON,
+	.flags =3D ALWAYS_ON,
 };
=20
 static struct gdsc oxilicx_gdsc =3D {
@@ -2409,6 +2410,7 @@ static struct gdsc oxilicx_gdsc =3D {
 	},
 	.parent =3D &oxili_gdsc.pd,
 	.pwrsts =3D PWRSTS_OFF_ON,
+	.flags =3D ALWAYS_ON,
 };
=20
 static struct gdsc oxili_cx_gdsc_msm8226 =3D {


>
> Regards
> Luca
>
>>
>> Hope that helps!
>>
>> Thanks,
>> Micha=C5=82



