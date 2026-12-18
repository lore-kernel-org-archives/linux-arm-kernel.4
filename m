Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 796A3606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 02:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LXTW2ODA;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QRbwp52g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z86dp30v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J9w/h+F/VOGZawA49iQZx7jCS2EHxXlcr6htLw+1cNo=; b=LXTW2ODAKPmk90+8Lwbj7yTnDf
	uK7mLY4dx++n3NGps8+i/CC+mUNnbJPBXYdahdHlSe3NriHNv6aqgkan647+eHxsYQ6+WMB9i0KUj
	Z1h8NMaZGvDS1JCoMbgjKscghc9EjcNqQ8K+2CfxnGVXzYAu5vYkwWi0DRKpoqVdt5JTEh/gGtOsB
	+yTMeE2ILPCbk6LODCwEjCKX7Jj2ZA78JPntnuVimPWF8WV/wZVnjhQ6cZoFbsm2xt+Mma+1IAhBA
	Ypqwh6WM9zpHaw3pJGiOwL6T8zF9OET8yRYlXGDtkltsq8CBjzZiWpZPGo85RBuKiAsCVknYmwON/
	4796x62A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNR4-000000010He-3oKd;
	Fri, 18 Dec 2026 02:11:06 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNR1-000000010HC-3EGG
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 02:11:05 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI1utOp710059
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 02:11:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=J9w/h+F/VOGZawA49iQZx7jC
	S2EHxXlcr6htLw+1cNo=; b=QRbwp52g6Q6V7rmKapBK6/V3M6hTz8ONCPYj8kP6
	1Pm4ITlqhURpEgrxRljWDq8jvUwy6PneuqJTZW1XqGBKeaSqfmLf3JSQETmi+eDI
	WbkEVvA1vMLcL/QlmMyi8KcJtZYtjyNolPr15k6L3AYFo/xzA4fukVaMFTiZ1e/E
	jF9vNs5l1d+dVmsv3PNCZlG08JXKa4vWb+2TroSYFhpt6qRZT74/98Ny+h63G5Cv
	ja9gekq/rZZuO839RNgz6gmcC3tc3r+pcN9YPYwd8Yx3XN0uLbnPnUW/FH/H3NLn
	Q4k3kPoQGqSA87upr/SADYlGt/cYL9EEPznSADJ6qIRCGw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5816j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 02:11:03 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-383ec96a7deso1895631eec.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 18:11:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797559862; x=1798164662; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J9w/h+F/VOGZawA49iQZx7jCS2EHxXlcr6htLw+1cNo=;
        b=Z86dp30vabojdWTue3m9rv+/rjD9nTe/PYHZfXBDWERr7qoNXslJ+ADwiFcWJhJuVz
         4YSO0NejfhFp8AmHxi9rFRd0wuQHhy6b53UHv0+tenzlaIzCfz8m7UYxc0OyG0ocwcl1
         vKaMBjIA4WAnKfZJ5Ufo4zaCCdudPMRORl0bHX7Fk0dM1oIpLZlVA3bO22ic1SiQl3fk
         h/L3Mk4/6zT31R2RJOXab5UEhQoSHFaIbdJgvgg/GFRQTuaDPGiz1NmBPD0ZQSQRoPZw
         8jYSzOKEXysO0+bjVuNewOG5F5K7JarJ5Um6vkmkWWfPJLZ9hkHsGv7wUgOHkPI1KxiK
         OJ6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559862; x=1798164662;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J9w/h+F/VOGZawA49iQZx7jCS2EHxXlcr6htLw+1cNo=;
        b=tmVeqg73GQgWa5VEBKYsp9SiLwr0IhSHLSmN0VTOjiWIbGFjh88zD/5Ptio8lNtQCT
         fdbkLTdMIMq6finlh0UZJ7RKRHW9IXH9QUcis/r5pmNgd0e2Z6ZRiMugo0I30YZ1R+Fs
         IwBMtApyM3JBY76duoWjw3NT2xC6AXmpt84EbNmPUbPCkrM02815mThJaeG41vlAfspH
         SpWRfQNUBeWCyw+Iz7yYWMzJfsU7et92IVa1hOFq9IznSdZhRD2iR2SoiZ8wxpYIhYb3
         UZCugWOuumvfCRCAn77hn+cMerYnhdylpkjB+CldYPWEZ04tdJxIBvJ5nNkRrIZE4ZTv
         +gPw==
X-Forwarded-Encrypted: i=1; AL+hErGYVctaibgIbG7DKJiDHWIwEyYTBKRYoC9sk+bue0VEKqeYV0iba57b0hiKTvSA79To2bAifgoqJ0+xECNC27qv@lists.infradead.org
X-Gm-Message-State: AB4q+uEL2TdddMxCgCFU2U3qJMtOPl7K4Ln8Xhqa467pAtatP4HGHW2x
	ZOgJy2LoEqE03PUtkeperwv1KmFQpxQEE2DfV+RzqSQfKzX0O+X/XwaMFVqkJ7/SzkIUmfNQbRg
	G+MRpQWsyrAAWnsUX4jLHibneRcdCwUzl1wTSb3u4wfY3hek/uVpEjZ7ooD1ufCErwbF14UT18Y
	xtQA==
X-Gm-Gg: AZFdTZevHzgCUH5BEarNKaNXUkiwUODkTjTKfYi5ktVau1AfX6izzojOrsILyvGvjmU
	KeXqmKvKUrRokYoM0bfXJmGS+s1T7SXT9MLDom6hMjk05SXEEIHqjFAeq6YpqBe659CyrCVFwoq
	Lq1dyOiitAt0F+d56QwrRtgedKjt3A+a7HBuxxANgItx9sU5hhR8GWGA1d6AY7CNn/lUkI7uwCF
	k1M8g5OOegztTj5/5bLicZmTerp29iW/Iq75pp9dO4TPXB7UY1hj+kbrNu7A8AFVg68b8/VIhhh
	4e+2x8FBZrYytTzT2dOs65Wsrvm13uZF3nzyiFFwv/BuzR9KeMGZhON+oYNQ1DXpGI2d0YkUz9C
	A4B94raNC/LxbVNccWyKFhr+MO61gG5LOubhGQGBZhEw70k4ZNTiEzs3Lk6FV3sqvCrcdfnnt2W
	T12gJAVjg0wZBYY61ohMomcBSKqNAULAkx
X-Received: by 2002:a05:7300:f60b:b0:389:f672:a6af with SMTP id 5a478bee46e88-38a726a8166mr4532202eec.25.1797559862255;
        Thu, 17 Dec 2026 18:11:02 -0800 (PST)
X-Received: by 2002:a05:7300:f60b:b0:389:f672:a6af with SMTP id 5a478bee46e88-38a726a8166mr4532170eec.25.1797559861665;
        Thu, 17 Dec 2026 18:11:01 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5e9da03bsm14722764eec.3.2026.12.17.18.10.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 18:11:01 -0800 (PST)
Date: Thu, 17 Dec 2026 18:10:58 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: Xu Yang <xu.yang_2@oss.nxp.com>
Cc: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org, Frank.Li@nxp.com,
        s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com,
        linux-usb@vger.kernel.org, imx@lists.linux.dev,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        jun.li@nxp.com, advaitd@mechasystems.com
Subject: Re: [PATCH v3] usb: dwc3: wait for the port to leave RxDetect before
 xHCI reset
Message-ID: <aySWMp653s5Pm9Kh@hu-petche-lv.qualcomm.com>
References: <20261216095703.1215657-1-xu.yang_2@oss.nxp.com>
 <ayOIvMlXvHi7H371@hu-petche-lv.qualcomm.com>
 <5ttyqb7m7d4d6k5dlqodyyfyyfc5wf2xxa6obz3656ctjqajgp@kmojzuiojitr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5ttyqb7m7d4d6k5dlqodyyfyyfc5wf2xxa6obz3656ctjqajgp@kmojzuiojitr>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAwOCBTYWx0ZWRfX4Xuoj5W+PWNL
 RgQKG3y0GUFrYZJdf4QNJi0tH8HmioOwHFVkyM3qZVGD1moi1Q5HIFYHfgo4WwZOnfTQkxKr6G2
 7YsJKs8ZxjkDNAX4zxzXq8MOzzCueF9gaaBS7m7LDC3L4E9VYGNLj5dGSzdZpa1Xl8xzSrm+nrs
 B8dStFM+dQFChKQJ8U0frO8YezavWEV6s38+8Z2VDF16e8jpSrf31X/OplPpusBUd99sfGDYSqd
 eQV5JZJ+LbfbRguz+xMjdp7YDS52VnOgIE8K5tqJf9BAeh9w0cBBPTRkZVvvYZC7lNWAEm6kYWa
 GUdIJMuJs1WgHm/9XS1DhhZxqk7lsrEFnomFEgjJ8ae6BWKLxSfVydhbSTxK4/Gn+n5T5E/8fwp
 AD40kU60LpB3VKl//rAjQAy+Zxw/V6M9Tm9tlsLSL4TTp7qH4upIjKI5Jw9vCvbvrgq+Z1cwO2Y
 vH5lyqqbSDe9p7lny6w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAwOCBTYWx0ZWRfX1sawgmOlIs0X
 SA1A5mFJc/oTkSJAJSEcA+V9UK1CEl3UWJXJ79+u0GuH7KsMXPMasSeP9WP3OoQmIVQL1uN/lu5
 aW1WdAQZHdncSl2c0Ze9mb/13B0WqoA=
X-Proofpoint-ORIG-GUID: UzfSanWQlgD7PS_PcoffxjY_DKBQ1xax
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b249637 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=hEdfcAjkDTFuX0a5:21 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=8AirrxEcAAAA:8 a=6lb1Hac2r3ysAUP6TZ4A:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-GUID: UzfSanWQlgD7PS_PcoffxjY_DKBQ1xax
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180008
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_181103_890884_0E9EF6EE 
X-CRM114-Status: GOOD (  34.91  )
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

On 26-12-17 19:18:33, Xu Yang wrote:
> Hi Peter,
> 
> On Wed, Dec 16, 2026 at 11:01:16PM -0800, Peter Chen wrote:
> > On 26-12-16 17:57:03, Xu Yang wrote:
> > > From: Xu Yang <xu.yang_2@nxp.com>
> > > 
> > > When the host controller loses power during system suspend, the port
> > > state is not retained. After power is restored, the port starts in the
> > > Disconnected (RxDetect) state instead of its previous Enabled (U3)
> > > state.
> > > 
> > > After the controller is switched back to host mode, testing on an i.MX8/9
> > > SoC shows that it takes about 2 ms for the port to leave RxDetect and
> > > enter Polling.
> > 
> > It may depends on controller's status. I think the state machine is at
> > Polling after it has run (RUN_STOP = 1) and there is a USB3 device on
> > the port.
> 
> After restoring PRTCAPDIR to host mode, I observed that the port remained
> in the Disconnected (RxDetect) state instead of transitioning to Polling
> within 2 ms, even though HCRST and RUN_STOP had been set to 1.

It is strange that the xHCI register bits HCRST & RUN_STOP are 1 without
software intervention, especially it is from power loss. I dumped the
related registers at qcom platform for power loss situation:

[before fsleep] USBCMD=0x00000004 HCRST=0 RUN_STOP=0 USBSTS=0x00000011 HCH=1 CNR=0

> 
> I confirmed with Synopsys support that this approximately 2 ms delay is
> caused by negotiation between the USB controller and PHY, potentially
> involving power and clock initialization.
> 
> If HCRST and RUN_STOP are set to 1 during this period, the USB3 device
> will not exit the suspended state because it expects either a GoToU0 or
> a Warm Reset.

I suspect imx8/imx9's controller and phy's power are not really lost,
otherwise the link should be at disconnection state during system suspend.

> > 
> > It makes all vendor's dwc3 controllers wait 2ms after power loss, and the xhci_resume()
> > will do full reset later, the reason for waiting port status to leave from
> > RxDetect may not convince me. Thinh, what's your opinion?
> 
> Yes, it will apply to all. The issue is timing-dependent and not always reproducible
> due to the relatively short ~2 ms window. It is easily reproducible on i.MX8MP, but
> on i.MX95, I can only reproduce it by deliberately adjusting the timing.
> 
> Based on my discussion with Synopsys support, it seems that the same behavior applies
> to other DWC3 controllers. However, I'm fine with limiting the change to i.MX SoCs if
> needed.
> 

Like above, I still suspect it is i.mx USB specific power state requires
this timing, besides, if there is no device on the port, you may not need
this delay.

-- 

Thanks,
Peter Chen

