Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B4E606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 09:36:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aUGF7FCV;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HTdlNbFq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BMdAe1WB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=376FnHpZwb4aGUgIzKTP8aQnCB0Z/C4vddC4Ur8MP6E=; b=aUGF7FCVB3cGlYmjXFE4/ZUQZp
	C/YFGMFcIypF7b+VQomjsXbzfHCnw5Vi7P1DD3SllacEzr4XW4y3bhfpwuumwJv/xyBXtElaDuE1O
	0htc/x4Aq1jJmNmYdEcnmyZEzr8NAZ/BAV398UwR4Aeq9Y19r3sNIQeMiXtYPESt8jSCGXb7kvq4H
	RhJfZ6wV/qKSr5hU98I9C+iyirGkpY7U6DcaoUi1dBJXgR8Ap4P7V4x4lCI3n/h1w+K42smRh4SWZ
	S2aqrRCObUUt0SAWS/Pg1f1nAW2LQycSS/kKiIGiiobIqQWHC9iMxI+o7cVHMYR0HNQUdU6/shsLu
	+Sh5245w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgIlS-0000000Cttg-1Ux6;
	Wed, 23 Dec 2026 09:36:06 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgIlP-0000000CttJ-3U92
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 09:36:05 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7p3Nw4111749
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 09:36:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=376FnHpZwb4aGUgIzKTP8aQn
	CB0Z/C4vddC4Ur8MP6E=; b=HTdlNbFqU22xVfGcFDurbDyoMtXE3Nx4fx8xSCOL
	wKFi2aBwgDodkqgaItdrDf5/ziribEpTuEqxUYYobjDvp/rhBGabzHpl/2mptEjT
	FUqwUK/DLm4CDTQDM+WlkjJBp8qzjxK4Abdx2VCT2iEeKL2VyWQp1ppfb/c44XC+
	EA/TyMTk0QwZMQDccDbO/+0W1FOF+81O/i6r1MzDi9eXPzfJ5WFBn2j9ZpvhJ5t+
	98U2ecPKSlqickd7QxhCVjDrEEtsWySDtTJPSyMte9+vubth9AiROcl/lRXH3QT0
	R8+H08XFkV2PC1Ia5zQcTxA9VwBPlYv6uev/MqKb/qSB0g==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqtmquqtb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 09:36:02 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b6202bd000so3579073c88.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 01:36:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798018561; x=1798623361; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=376FnHpZwb4aGUgIzKTP8aQnCB0Z/C4vddC4Ur8MP6E=;
        b=BMdAe1WBGsSSdtQTUEpaS4kdtcRCNjkK7RnOncuo13zmJUJpFjwD2ZsuZwnT83L4IM
         diLagcmJUyLV3bX0Xt2GCZkmWFNUOE6284L7Qc+dAmrsm+UP95zDaByO5T7uHRB1qdOa
         h8JhjmlCqk/pKwDaCn7mY5SJbmJkRtBTZ8+jZ19JQXmS/vOxzGppu9BGkvtCtTlAdejy
         jvskNLFKO8vrmKnZjLp2Qf560n/VWJVDr2MA2CHxcC3J1H080gnrgW8ZMnWt0O4VfO9o
         VIzuGkGrbmj808AWa5wVd9JWfcbOnT9mJIRDqX8QYHFFnyfjb5LcrHelV/reyNN/7BOT
         Rt+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018561; x=1798623361;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=376FnHpZwb4aGUgIzKTP8aQnCB0Z/C4vddC4Ur8MP6E=;
        b=vDU/tUIc8kSOb8ED7wirdlzJ69cA/2bMbIwRwD56oFdS1RvNV47fI+FtkXhimWWydb
         /aJqX/uujQT9FFsLptrpPcSgKydog3ITh5BJIfpDOEG71kJ1BL+vpVhkNXiSYrvsxSwI
         JMJiTGCgnAHGnoualFE/b965CPoylSv4MHy10MjFXHfkjtmk46gcFl3RsDmFCQUnOI0c
         vxig8L7HHCxzLka2r+j1jxeiiCVmeUlDpq/7ZXQBP/YTrj5CSiP+K0BLHS6aAuCiWswC
         J/c/QYfnyXYJDMHaD1csH0EuwRFK+TNdgUl0xH0pjAOTQRcKgPIl4HmDVVWR4s0ZHwuf
         6Tpw==
X-Forwarded-Encrypted: i=1; AL+hErHiGWlWb+Wzp0JW1/+yzE8zVYxX5RWyQjSV9kvqiQ0jPQzTDmN/N3L+Rpbg17/2C7wJ7VcIJ/lJahrKl2BVf6BR@lists.infradead.org
X-Gm-Message-State: AB4q+uE4gI9+E41Uy7+nBlstZiAI3jVCqCcyUhtbmUZcSrfsqm9X7Vgn
	sJE89iqAtvhQ70iwPe0MMXdLBABSGR7P8/rqvs3E5WT48s0i+Et44PCAYYjdhenC1vzkiD9wbWL
	Xek51F1BU2sd4xBfYOmRu7saQjZk0NSx7yBMiPAsu6qlfOIrt+hixloTkGS7iHvVD3dPIuyNAnr
	8vPQ==
X-Gm-Gg: AZFdTZdc78tfUbTAdYbtbdD0twlNs81WbfMgQypZUwjfq85Xyc2Ris6jXZREImk1CQh
	WDomL+K0e8kUkXposCNDno8ehPtyuH1+uz1vI06q4yp30zsgIB2g9MiOgaW9u4tSqsT79MU29ax
	gU9SGjR18Exlug1+QHwFRFCOfSD6lamaRQpsYYdsP/w5kRx1s37vGmPKJXHn8CJ9KjZJdYGO27N
	3GeYibqoC+ftGISEk41LrJLQZKrCRL32D+iNGvj60P7TGel7dCrBAqQYxLURBtdQsPm/lTPGAVY
	16yfVI7LIebALMVtt7aQ5AhBBbiObfgBfoVhOOFAavYUSsOLH/u4NsSk1rBiy/ZUzzIGgeyWKyf
	8pwKcpOJOp1b0IEMyB/zcb+vmGj21obbisiJibskulgtpXtgegoZYY2tkglHSJmttaufE5BCPkM
	5L7jLFZ+CmSseN8WYXRN3sssMVodVdRpdTaw==
X-Received: by 2002:a05:7023:c9da:10b0:1b6:2f11:662 with SMTP id a92af1059eb24-1c9b3734733mr4480218c88.2.1798018561345;
        Wed, 23 Dec 2026 01:36:01 -0800 (PST)
X-Received: by 2002:a05:7023:c9da:10b0:1b6:2f11:662 with SMTP id a92af1059eb24-1c9b3734733mr4480183c88.2.1798018560727;
        Wed, 23 Dec 2026 01:36:00 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm39148066c88.13.2026.12.23.01.35.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:36:00 -0800 (PST)
Date: Wed, 23 Dec 2026 01:35:57 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: Xu Yang <xu.yang_2@oss.nxp.com>
Cc: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org, Frank.Li@nxp.com,
        s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com,
        linux-usb@vger.kernel.org, imx@lists.linux.dev,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        jun.li@nxp.com, advaitd@mechasystems.com
Subject: Re: [PATCH v4] usb: dwc3: wait for the port to leave RxDetect before
 xHCI reset
Message-ID: <ayuV_d0lLVbgJSVA@hu-petche-lv.qualcomm.com>
References: <20261221072544.4187664-1-xu.yang_2@oss.nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221072544.4187664-1-xu.yang_2@oss.nxp.com>
X-Proofpoint-GUID: -tZFohf9qVAlLZ9aXTIykqINK9sA-qsB
X-Authority-Analysis: v=2.4 cv=S+NMU4sP c=1 sm=1 tr=0 ts=6b2b9602 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=hEdfcAjkDTFuX0a5:21 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=8AirrxEcAAAA:8 a=1sDxc9piAAAA:8
 a=EUspDBNiAAAA:8 a=7l2gB5CsgU559HODsBwA:9 a=CjuIK1q_8ugA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22 a=ST-jHhOKWsTCqRlWije3:22 a=SbZ2-jNbB10f3ECG57Fo:22
X-Proofpoint-ORIG-GUID: -tZFohf9qVAlLZ9aXTIykqINK9sA-qsB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfXzTw/oUtKml0W
 8ThZTjUiIOz0oSMeOgqYYTYdxGqzzyz7nG8VzWbRcmtfAaxRz6DHqEDo8kHxkk9FPbyUPD3U136
 0IlZPRBrYJhUMREribphznru+iQ2dl8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX2BMeSvSriM0n
 MJdC0q0ixknJhPHQpcrAXrKfFcrv9aWtHnJEMGMy8q/vB4KMItHeQGD91KlKTEehyXcPZpSA5c8
 8M71yB0Yd19DgteYqiZGkvfW3iwT8djK7DzinFKHt9bB79Q4VTAf9ksEW9yb4tZO/oC/+dewHg2
 B2ExV5ghaNpI4/SVb21iAu+m2aRnhLiuGTx7T5Iq7aiywYS9IjVoxzSqJ//aTz0xMfJQE2QMna6
 /IT2bXNb642ITlfAuaamccxo81KLSioPGqaXscc6hVATvhnFGMB3rzwWhh42SXUL//dsHihMK87
 4PlF9/gHm4//mCZqF2sSxQfftOJdL9tA1gj8JcIc4i8xiKLdzwLNosif47Ags/F/nHMqm5yePaA
 BCFKUrENu+npllocsJebOFDj3IB7ULjJF8M58s2GrBgaTQ4cGC5SK+jQPMMNm6RuFlsk3ifEzDD
 FHjPtiaQ+/QiN9vuVvQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230036
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_013603_911751_9DCC63B7 
X-CRM114-Status: GOOD (  40.20  )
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-21 15:25:44, Xu Yang wrote:
> From: Xu Yang <xu.yang_2@nxp.com>
> 
> When the host controller loses power during system suspend, the port
> state is not retained. After power is restored, the port starts in the
> Disconnected (RxDetect) state instead of its previous Enabled (U3)
> state.
> 
> After the controller is switched back to host mode, testing on an i.MX8/9
> SoC shows that it takes about 2 ms for the port to leave RxDetect and
> enter Polling.

At Qualcomm platform, if I assert/de-assert reset to controller during
system suspend/resume, I can see your results, it takes ~1.8ms for
port enter Polling after set host mode.

After calling dwc3_set_prtcap(dwc, DWC3_GCTL_PRTCAP_HOST, true):
DBG-PLS usb3 port1 t=+0us: 0x00000280 0x00000280 Speed=0 Link=Disabled PP
DBG-PLS usb3 port1 t=+309us: 0x000002a0 0x000002a0 Speed=0 Link=RxDetect PP
DBG-PLS usb3 port1 t=+1774us: 0x000002e0 0x000002e0 Speed=0 Link=Polling PP
DBG-PLS usb3 port1 t=+25951us: 0x00021203 0x00021203 Speed=4 Link=U0 CCS PP PED CSC

At default Qualcomm platform, although we power off controller, the register
content has NOT lost, it seems there are retention logic for it.

> If xHCI is reset while the port is still in RxDetect, the
> port does not issue a Warm Reset.

I have also tried this, it is common behaviours.

- PLS=RxDetect before issue HCRST = 1
t0: PRTCAPDIR=host written
early: t=0 PRTCAPDIR=host, RxDetect at +357us, dwell 0us, HCRST written at +358us, done at +2801us (ret=0), traced until +52803us
early: usb3 port1 W t=+2us PORTSC=0x00000280 0x00000280 Speed=0 Link=Disabled PP
early: usb3 port1 W t=+357us PORTSC=0x000002a0 0x000002a0 Speed=0 Link=RxDetect PP
early: usb3 port1 D t=+359us PORTSC=0x00000000 0x00000000 Speed=0 Link=U0 /* HCRST = 1 */
early: usb3 port1 D t=+2800us PORTSC=0x000002a0 0x000002a0 Speed=0 Link=RxDetect PP
early: usb3 port1 D t=+2802us PORTSC=0x000002a0 0x000002a0 Speed=0 Link=RxDetect PP
early: usb3 port1 A t=+4756us PORTSC=0x000002e0 0x000002e0 Speed=0 Link=Polling PP
early: usb3 port1 A t=+29085us PORTSC=0x00021203 0x00021203 Speed=4 Link=U0 CCS PP PED CSC

- PLS=Polling before issue HCRST = 1
trace: usb3 port1 B t=+0us PORTSC=0x000002e0 0x000002e0 Speed=0 Link=Polling PP
trace: usb3 port1 D t=+0us PORTSC=0x00000000 0x00000000 Speed=0 Link=U0 /* HCRST = 1 */
trace: usb3 port1 D t=+2355us PORTSC=0x000002b0 0x000002b0 Speed=0 Link=RxDetect PP PR
trace: usb3 port1 D t=+2357us PORTSC=0x000002b0 0x000002b0 Speed=0 Link=RxDetect PP PR
trace: usb3 port1 H t=+20006us PORTSC=0x000002b0 0x000002b0 Speed=0 Link=RxDetect PP PR
trace: usb3 port1 R t=+104958us PORTSC=0x000002f0 0x000002f0 Speed=0 Link=Polling PP PR
trace: usb3 port1 R t=+110374us PORTSC=0x002a1203 0x002a1203 Speed=4 Link=U0 CCS PP PED CSC WRC PRC

I was wrong before, it looks like a common requirement that we need ~2ms to
wait PLS for Polling, and Polling status is the pre-requirement for port
reset when issue HCRST.

> 
> This prevents the link from recovering because the USB3 device may
> still be in U3. Once the port enters Polling, it sends LFPS.Polling, but
> the device does not respond as expected. After three Polling attempts,
> each taking about 360 ms (tPollingLFPSTimeout), the controller reports
> the device as disconnected.
> 
> If xHCI is reset after the port has entered Polling, the port issues a
> Warm Reset and the link recovers quickly after the device responds.
> 
> Note that the link keep at U3 in system suspend state because the analog
> circuit of PHY still remains powered on i.MX8/9 SoCs, while the digital
> part of controller and PHY are powered down. Also between the controller
> and PHY, there is an isolation module which preserve certain signal states
> before they are powered down.
> 
> Add a 2 ms delay in dwc3_resume_common() right after PRTCAPDIR is restored
> to host, since that's where the issue start. This allows the port to leave
> RxDetect so that a Warm Reset can be issued, avoiding an unnecessary device
> disconnect during system resume.
> 
> Closes: https://lore.kernel.org/linux-usb/CAAPs2HRD0tdyT8sz2phFUQhkSPQ_nx7+GSA=OimAqV4kxcyoeg@mail.gmail.com/
> Tested-by: Advait Dhamorikar <advaitd@mechasystems.com>
> Signed-off-by: Xu Yang <xu.yang_2@nxp.com>

Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>

Peter
> 
> ---
> Change in v4:
>  - Move fsleep() into dwc3_resume_common()
>  - Improve commit message
>  - Keep Advait's test as no big change
> Changes in v3:
>  - Check dwc->xhci_power_lost as suggested by Sashiko AI, it's more
>    meaningful than previous check condition.
>  - Drop the addition of the needs_full_reinit flag in dwc3-imx8mp.c
>  - Use fsleep() as suggested by Frank.
>  - Add Advait's tag
> Changes in v2:
>  - Rebase to latest usb-testing branch
>  - Add it to newly added dwc3_xhci_resume_quirk()
> ---
>  drivers/usb/dwc3/core.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
> index 46d793d20576..6b8c3d35bbc9 100644
> --- a/drivers/usb/dwc3/core.c
> +++ b/drivers/usb/dwc3/core.c
> @@ -2713,6 +2713,14 @@ static int dwc3_resume_common(struct dwc3 *dwc, pm_message_t msg)
>  			if (ret)
>  				return ret;
>  			dwc3_set_prtcap(dwc, DWC3_GCTL_PRTCAP_HOST, true);
> +
> +			/*
> +			 * Give the usb3 port some time to leave RxDetect before
> +			 * the xhci driver issues HCRST so a connected device in
> +			 * U3 can receive a warm reset.
> +			 */
> +			if (dwc->num_usb3_ports)
> +				fsleep(2000);
>  			break;
>  		}
>  		/* Restore GUSB2PHYCFG bits that were modified in suspend */
> -- 
> 2.34.1
> 
> 

-- 

Thanks,
Peter Chen

