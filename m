Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878F4606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 04:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LMQZehLd;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j5lMs8VD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BkWb8jGq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=I1Ii3NOSM8+h09Xf9yO4WRPiUwYMEghKNP+Q5ec1B+s=; b=LMQZehLdRaLQieG9yBupxMnQ29
	5jOUso1rfwF+59Ldtj10uUFHH/zaGBM7AK7Bi54+jcc3mTXgNabfPE6t6B8znvTjwO2P01UEofQmA
	/RBtZ6ZzJBfXn6sDXwNRsFRJu/g2tMAayv74aUyhttcBHGpt2/5EyQNUPZaPma7hQCsqplyWlpCqL
	+5PhUUjqxroa0Z1UGow7admAYvhxZfT3hSdEovg60Cqd95FlUuzTUalj4tMmCDwQRwMfFUPnOpblW
	gK6BHz1ARYB14OIy7ss3/nYteONmUXuQ2h4x1FWVmxHDyPmcVx5htGqMGBlzUtG6Fc9NJWvQxoacU
	4qKSFcMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xePin-00000001BGH-1CxN;
	Fri, 18 Dec 2026 04:37:33 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xePii-00000001BFs-2Q0P
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 04:37:31 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bJhK1305356
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 04:37:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=I1Ii3NOSM8+h09Xf9yO4WRPi
	UwYMEghKNP+Q5ec1B+s=; b=j5lMs8VD4WZ6RvWupoGu4WWMZlNSRjxQfULAZ/ab
	1auf73efclXUNIqHIQKBSD9a5rgKWw/Uzpx1uUm6IhmEL//61GqaU3MPs/GuWt8s
	T/8eN32E0/n+8z+qh0QFXleiaHbAi3eGvUqfGLS7BhMBz9pw5hTwkvGZcWl+w8Dl
	eNa2fX6fdOpBxUBip8aEhKQU+JYxefQIIM9nn69ECF0CbuHwpGT6QdF9S4J/j0YF
	2dQujNfma2Wcnxr9KFA+TTbKa9gH0fvHdoikEjsDk9MwargbwSpuRTWYYejwk1TF
	rG/Fqg+zuAcaQaIkCiBo0c9ERInbxwU7/8aNxkVAhzijAg==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a0qf3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 04:37:27 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-139b62317d0so4570797c88.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 20:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797568647; x=1798173447; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I1Ii3NOSM8+h09Xf9yO4WRPiUwYMEghKNP+Q5ec1B+s=;
        b=BkWb8jGqMGm4PUsClotKdXXpgCbezkIw0AjRwhJKASzq9jH8TKB+TcdYs18LkarM2S
         qPCtSbLt+5loekx2JeDIkrW9HNzaP6xh2COvxspBjUlZZyRx3sCoZJH1Ox4DGR2URqwu
         Z3a4UVwFdLKosg8JndxGbdLIhzKK047xN5b7esGGjlasSbsffoNLA/qEhhgRlgJ2eaDd
         jesz+GsG3af1+EN+YpW/hqBXubbprkzoDTx3yzVP0A0d9Cv9hhIYebY9H8gaQ8axQY9E
         QAzTsCZrOKWjvRFuaQnoS9I6TYECr/b8eQj6nk7lv5cA1pECEwsTh+ReYEpb0AmXR+jd
         mWJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568647; x=1798173447;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I1Ii3NOSM8+h09Xf9yO4WRPiUwYMEghKNP+Q5ec1B+s=;
        b=T2lf1jbT3VOOVTxaCLFg9J+wL3cSTnoOMZM3TsCJ0ZeefN1QPTYRFerzXQiHnKaJzK
         1yfbYK0oKchEwS4oiqyq7Gqe0zKTZ0oRpgWszf5RLAje6J4g54WHMcaXQCtwNc6VVXDG
         jfilVGCMWC9RvxndThtGPpEeCY7rO07Iji9BRejPqIaLvQuuje64t7tBxoll57+gK49H
         +g/j3QpU8dJlKVQJb4HyZ+kDN30GLl+Kj5HV0dw6miposa4jG0/HlLurDutFN169dWdJ
         QaTS+KZc/Jxa7aiK8evz/IO+8gY9u3vSbLDVOjAkrNek3mDu7Sy3g07B9E8lTyqmgjMr
         jPoQ==
X-Forwarded-Encrypted: i=1; AL+hErGHx8wqSarbDfv7jS3lfL4czwslhXv+ZWRnt6+Sxz/BxpjLKJFBrkky6eZrbB43QIh0P5efXQ58lUsAZu2s7w5l@lists.infradead.org
X-Gm-Message-State: AB4q+uFuHCTmMOU+XiSzmwHjq0YHEuIyTEHIV2MKuVgWF5jCYDqd9ifX
	0ESVA9WeDiUeTjAcD8AvcQUG3qQp8oA1AfnRZXdBvtbhzspVNLxlE85LGnfgpNv+UxdMFzJ006M
	3Gul4+rlZxdWODOOHkF9BfPuM25YY71BIIrsZHOIBgUpZGmrPDJpbs/bs8PTn53jVhwSwNnWI3r
	yiOXuoXBEvH5Ng
X-Gm-Gg: AZFdTZe4vbRYaBrpq7I0j48c1wuC6yPdWgf1Fr7WXi2WHlN2+FojswOHOG+xCGRsaVQ
	5RXCp1PEBux6J+7IQydpGJVMDJO9xJWHmkBRXpKLQHUTlkfQP76xrCkSc1f4NqsAptsnvRosvRS
	kkUN+p+P91S0JhcM18NQnuUq15v7AM99WhS7NStT9XAHAK66zhrlBYz5n3u3Nmmb+kkqcEDq7w4
	B2fKCkLVxaW2RC5OCcBEb0ueaEfM1eVU6Oo7NEsDgeQahKhXUSisyjDPygAe9SLAecxUKGvcrS0
	C7xojaq0lQ0zA2iXM80buGwaFgog1Z568aRQZyg7LgbFKWortbyS13zx0qbt3xeVJ/fqIl3sHvr
	LLxmcsmR9Qp816ECxOMQYh8ETxSoYhUila914gUs5LQ8QrhC5zVnPm4SNgyWcUxfAseyG/5zMne
	33nmR4Hn3tiIcgOipqZul1qjyO0UXqYOPNYA==
X-Received: by 2002:a05:701a:cc10:10b0:1b5:e9d:c641 with SMTP id a92af1059eb24-1bc0acc7da0mr4052107c88.18.1797568647018;
        Thu, 17 Dec 2026 20:37:27 -0800 (PST)
X-Received: by 2002:a05:701a:cc10:10b0:1b5:e9d:c641 with SMTP id a92af1059eb24-1bc0acc7da0mr4052081c88.18.1797568646440;
        Thu, 17 Dec 2026 20:37:26 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a92e5sm22728817c88.8.2026.12.17.20.37.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:37:25 -0800 (PST)
Date: Thu, 17 Dec 2026 20:37:24 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: Xu Yang <xu.yang_2@oss.nxp.com>,
        "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
        "Frank.Li@nxp.com" <Frank.Li@nxp.com>,
        "s.hauer@pengutronix.de" <s.hauer@pengutronix.de>,
        "kernel@pengutronix.de" <kernel@pengutronix.de>,
        "festevam@gmail.com" <festevam@gmail.com>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "imx@lists.linux.dev" <imx@lists.linux.dev>,
        "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "jun.li@nxp.com" <jun.li@nxp.com>,
        "advaitd@mechasystems.com" <advaitd@mechasystems.com>
Subject: Re: [PATCH v3] usb: dwc3: wait for the port to leave RxDetect before
 xHCI reset
Message-ID: <ayS4hLRyk2pFNQ-s@hu-petche-lv.qualcomm.com>
References: <20261216095703.1215657-1-xu.yang_2@oss.nxp.com>
 <ayOIvMlXvHi7H371@hu-petche-lv.qualcomm.com>
 <5ttyqb7m7d4d6k5dlqodyyfyyfc5wf2xxa6obz3656ctjqajgp@kmojzuiojitr>
 <aySWMp653s5Pm9Kh@hu-petche-lv.qualcomm.com>
 <aySaHgoSU8lkr-cz@vbox>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aySaHgoSU8lkr-cz@vbox>
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24b887 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=hEdfcAjkDTFuX0a5:21 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=DGreIBxERxXxc4WBkqMA:9 a=CjuIK1q_8ugA:10 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxOCBTYWx0ZWRfX78jkOV1BLN4a
 cgwRV9n1LrlithXRg9zWqrU8aUXVdEc4JAmfAZJPEAI/4dPGg3cpu8AxOGEnpNrcjO2N5d4F7jA
 HWgF50muRmgSBbhvea/qmnNXZgcwBMScoD8KjIV3w8QDtZDbcer19QI3an3rnFaYrP6GTzdDQdB
 8w19S7fyBbhWHlxnMy3qFA/ZILgZ1eebK0y1aakF0L02JVZ83lGZ+EKExzvEh3vVTZh7d+XQZBL
 7dftm5Rzhfx9yY3VDVzMk0m3WBxb253BfP6qQEBmugKmnKcWyiin7hhThzJwsgwMQ0E92rEU6Z2
 LbIGA1HkGivx4GzRz7pugDOfMVTApde15T5zi6PxLUdGSMeDIzPpc09DtdanC5g8M1ok8bRtIe/
 xlZR1FZykW/Zz6Y96h/ujq+mGLF+trDlanqGgFBeRTNsW93ub6hJ85SKRLci7NTHQeujuCyOSQW
 pTAu1oUKEQBXK7+OQCQ==
X-Proofpoint-ORIG-GUID: MUokxNaoV-YjHVckW2aF0aKs-d46jUe_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxOCBTYWx0ZWRfX4QVmy2uEqABG
 iL63T1K8XLwGGr9kkphpOAYzSwqc/wAMBrXB+qo0DeG0MEcthiXfGQ207xYl1WEUV7iXXPnvy6e
 jQDvXCCtU5nUDs7NmFE1X4pie6JmCDc=
X-Proofpoint-GUID: MUokxNaoV-YjHVckW2aF0aKs-d46jUe_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180018
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_203728_625656_39BC58FF 
X-CRM114-Status: GOOD (  38.49  )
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-18 02:37:57, Thinh Nguyen wrote:
> > > 
> > > After restoring PRTCAPDIR to host mode, I observed that the port remained
> > > in the Disconnected (RxDetect) state instead of transitioning to Polling
> > > within 2 ms, even though HCRST and RUN_STOP had been set to 1.
> > 
> > It is strange that the xHCI register bits HCRST & RUN_STOP are 1 without
> > software intervention, especially it is from power loss. I dumped the
> > related registers at qcom platform for power loss situation:
> > 
> > [before fsleep] USBCMD=0x00000004 HCRST=0 RUN_STOP=0 USBSTS=0x00000011 HCH=1 CNR=0
> 
> The xhci_resume() sets them. The problem is that it does so while the
> port is still in RxDetect.

Yang, after you add 2ms delay, when you see the PLS changes to polling?
Just after 2ms delay before xhci_resume() or after set RUN_STOP=1 at xhci_resume()?
I had thought before xhci_resume is called, so was I wrong?

> > > If HCRST and RUN_STOP are set to 1 during this period, the USB3 device
> > > will not exit the suspended state because it expects either a GoToU0 or
> > > a Warm Reset.
> > 
> > I suspect imx8/imx9's controller and phy's power are not really lost,
> > otherwise the link should be at disconnection state during system suspend.
> 
> The device stays powered by vbus and remains in U3 either way. If HCRST
> lands while the host port is still in RxDetect, no Warm Reset is issued,
> so the device stays stuck.
> 

If both of controller and phy are powered off, who powers rx/tx, how could link
is at U3?

> > > Yes, it will apply to all. The issue is timing-dependent and not always reproducible
> > > due to the relatively short ~2 ms window. It is easily reproducible on i.MX8MP, but
> > > on i.MX95, I can only reproduce it by deliberately adjusting the timing.
> > > 
> > > Based on my discussion with Synopsys support, it seems that the same behavior applies
> > > to other DWC3 controllers. However, I'm fine with limiting the change to i.MX SoCs if
> > > needed.
> > > 
> 
> I don't think the window is platform specific. After a reset, the
> controller only starts Rx detection once the phy clock is stable. That
> time depends on the phy, so other platforms may just not hit it.
> 

Do we need such delay at initialization?

> > 
> > Like above, I still suspect it is i.mx USB specific power state requires
> > this timing, besides, if there is no device on the port, you may not need
> > this delay.
> 
> We can't know whether a device is attached until Rx detection has run.
> 
> I'm fine with keeping this generic. But we should move the delay to
> dwc3_resume_common() right after PRTCAPDIR is restored to host, since
> that's where the window starts. Also skip it if there's no usb3 port.

If the delay is for waiting PHY stable, we may need it after PHY is active,
after below code at dwc3_resume_common().

		/* Restore GUSB2PHYCFG bits that were modified in suspend */
		for (i = 0; i < dwc->num_usb2_ports; i++) {
			reg = dwc3_readl(dwc, DWC3_GUSB2PHYCFG(i));
			if (dwc->dis_u2_susphy_quirk)
				reg &= ~DWC3_GUSB2PHYCFG_SUSPHY;

			if (dwc->dis_enblslpm_quirk)
				reg &= ~DWC3_GUSB2PHYCFG_ENBLSLPM;

			dwc3_writel(dwc, DWC3_GUSB2PHYCFG(i), reg);
		}

		for (i = 0; i < dwc->num_usb2_ports; i++)
			phy_pm_runtime_get_sync(dwc->usb2_generic_phy[i]);
		for (i = 0; i < dwc->num_usb3_ports; i++)
			phy_pm_runtime_get_sync(dwc->usb3_generic_phy[i]);
		break;

-- 

Thanks,
Peter Chen

