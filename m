Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 004E2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 07:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uXLvm+um;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gM6OaUdc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qc5LktYe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t4zCtGjwci8cZnqqc1X4sUEj3J3T0leaqxeuNfb8ovY=; b=uXLvm+um37LN2b7CPNAcx+wCjF
	MFxHcctjDTjybyXLrA4MbizDaPm/sW3jfhHsBjJJa7psLiRSTeMsbIeGcGsj5YDOusnG3crnTpLbF
	wTcW4ED7+VvUdpOiAYcQYn39hLSSHt1t8V9tPn0Ka7rJXZ6cy5AbL/90YC1RHqJZ4oUB7rbdfFekT
	qax612vHzcw01Gz1AJKoRF23ij9RfvbLi9GwgBXuN8Qz1mftPtn3XQ0A24aeKMJFJks2cSNQPpP7R
	gWVVMRQk7Nr+t9WvrVv0YUv42S6r+mDhphNyOQn0ep6F9pf6kOeftwhO69k45A0R6brj0jIXLT0/L
	o2E4XITw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5Uo-0000000Fu5Y-3ZRu;
	Thu, 17 Dec 2026 07:01:46 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5Um-0000000Fu4j-2uqb
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 07:01:46 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bXeT3029141
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 07:01:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=t4zCtGjwci8cZnqqc1X4sUEj
	3J3T0leaqxeuNfb8ovY=; b=gM6OaUdcx9C57XQCcSSP2yBy2syqcFfBxctybCi6
	4laZuU5Z7wYG3C1kYBJETYxKTnOn/bLBKtT+aX7pITF3ovmXlmfIPEGsv5iedbDo
	zRU3exo4m6r/2Qohl1wvnOvyIIjNmNnm2VbvjN6XxeFBw4UdrfvCfvfJLyJB6MD/
	2FmkqY+3W6zpQxgjbOt2xbj9JJngP2mBeBNqCMKE3wYesLsCQvYOcJz2geR2/OXc
	m8tZow8i8qoNb47nPmI0Stx65MNGD4gCIwpF6GT3j8mabVdvK/embKn3A/GDMC2O
	pbtCc0My5if5NQY0xCyLJ/Koq6zD0sqCflvgYvYaBjZQrQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01cam7r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 07:01:21 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38355b03cb8so398832eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 23:01:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797490880; x=1798095680; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t4zCtGjwci8cZnqqc1X4sUEj3J3T0leaqxeuNfb8ovY=;
        b=Qc5LktYem6WeKj758hRS25YDjFrhoXUIJQdQNjrXPwJ+wjdgkO7fMyaUHCk7kactC9
         ppteScWWcp15Z6yO2cvoKGGhWuohQ9UWBfKz5HFzdoSSLsgB7/KHeOQZiSs602M0Zooo
         IRc1zrR3U4NEP0bxuFD41bsfeuFIoutQSoZkqIXoS59rme/ZeEfUDiB24CmUucojAOMo
         SM8OUX2trAPrSEPqQzUCi62g8IaRhnf2UbCvWCi7GtPXtNXNsOa743RFAmD8v65r9jor
         JXwWVhOohus/6tOi3VwbbD+7hgGHbX0DIOg4zJRctgZHvff1DAZmOLSmgjjoamCCRZhT
         qfOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797490880; x=1798095680;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t4zCtGjwci8cZnqqc1X4sUEj3J3T0leaqxeuNfb8ovY=;
        b=iDMEhN707k+T8akutN3BOLr0NzGcqFgGY3qoQTf9kNXVwDGAXDzjhrjvG1ojQSKyzd
         m0m6KaS7ohfELAOGURhBJnsQx7B/BDH3aeNMzgGuCBnKEMCtC/XbpJzW+ZasB9iA4AfD
         LOSZWh8nnRCDDI+YCvUPLWigLFlGHaTpchEzKMdAoBnmifVD4DmM7U0i4x0wx3O8INoF
         zE2xzbAlKZsqeCZgtWjaC/iKap9EvM8lCeFVT+cOUZ+bhndakmPcsRV254eqCIRGS1VZ
         dlcEaLKnZXyl7WAKli4/mVhT56gdkUXVnWKqAxh0t+8nr8+A1ovRiCi0+QMyKzK6HdJW
         23sg==
X-Forwarded-Encrypted: i=1; AL+hErG9d8XnRXeeG7177JTAgoFLo2LyQhurUHQZx3FTg6RNEyHADZ3rpQP91sojNMakevko917JXdJmGN2sVCitU/09@lists.infradead.org
X-Gm-Message-State: AB4q+uE9xEc4lUZB9XAh/l1eyLe4a8h1kjLRNL6IAKEmHZgebtW7jqx4
	O3Fk4BVz5OGywzQEomMsorxeTVy5bX2ehLtnxN2GlNHOxCTnTqJmZx+ZKZ5+cd2TKkTuSD/l64+
	56UaLKl/PT/OK2igLRwe/OdUWGITkMWjFXQv59XUfK5ZXxBOt4pTDB/1Fa7FzR+XimBL8gx30FY
	TZRQ==
X-Gm-Gg: AZFdTZfavc1aw63KbAebyE7rJpKbvPbwpmjJxqkRg/bYuaMxpzHJePXDXycjmHjPOMe
	GoCsdLWcDkvNSwf6BjW4C0kZKxeDPrQDJsux/bjzzXYaDzEgsEPzHg4fM1wdGXb5wloDJBo9JVn
	Qf28rzL4UDpj5QxEppoexWURE6mKMx5NjVRIhE/sH2ib+dUkXaJihKN62N0AnQZi2bp1jFgIUXV
	Wu6pU40Z2eiQ6esMlySB4wwHz1C00mnXy9AD+EfHTVkm5zZngVFOYHc1ZTFFZhTJO5MH1covVVo
	P2WSmLNIKtwY1YVLFdmR/v8zCwDO+btxuIlB9jlLEVqrZqeoU8MEd4k4Y/x5edgb8Qr0x20M5VN
	Mx1vBwcJ6zig3cLOapRoYfvsan3syOnMrINICqEzuZ/TcAgRpudWLNB2QcnaUsmhOFItRqBc95N
	yaw2GdaSy6i2miohERmCHwEnYd1fqOoT5w
X-Received: by 2002:a05:7300:6da2:b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a7259458cmr1081174eec.10.1797490880250;
        Wed, 16 Dec 2026 23:01:20 -0800 (PST)
X-Received: by 2002:a05:7300:6da2:b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a7259458cmr1081128eec.10.1797490879540;
        Wed, 16 Dec 2026 23:01:19 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5fd0a24fsm7923862eec.16.2026.12.16.23.01.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:01:19 -0800 (PST)
Date: Wed, 16 Dec 2026 23:01:16 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: Xu Yang <xu.yang_2@oss.nxp.com>, Thinh.Nguyen@synopsys.com
Cc: gregkh@linuxfoundation.org, Frank.Li@nxp.com, s.hauer@pengutronix.de,
        kernel@pengutronix.de, festevam@gmail.com, linux-usb@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, jun.li@nxp.com, advaitd@mechasystems.com
Subject: Re: [PATCH v3] usb: dwc3: wait for the port to leave RxDetect before
 xHCI reset
Message-ID: <ayOIvMlXvHi7H371@hu-petche-lv.qualcomm.com>
References: <20261216095703.1215657-1-xu.yang_2@oss.nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216095703.1215657-1-xu.yang_2@oss.nxp.com>
X-Proofpoint-GUID: 1B32i6H9L5hcPHwAgHeWWS3sWl3cqMvh
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b2388c1 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=hEdfcAjkDTFuX0a5:21 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=8AirrxEcAAAA:8 a=A-rJ7tJta96Rih2zpXgA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNyBTYWx0ZWRfX077ntKNnrI8m
 Ei5BwgVbaM7Yn4MFn6XJfyIYkhDNFHw8CFOKzVC/SqW1LtHqEiZkYYOksR1H9cTxKs1uUnS33ZQ
 bIIdPjqWMGmDuOflJJApf1TBKg37mL8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNyBTYWx0ZWRfX1SvDHw6TNvPZ
 DeFLTDZkyAiH4DBfWJjHlv60emZR1TwzjfCQMaJC8PkDebjRCxqTSoOeAiKFsLz775an6zrB8UC
 XV2gIsHtKH4qG9L9N/YhGkIUr1r7TaA5aAtCVJWXMJgYMNkzc5CHSeXPzv+FLl1uVm8X7mLcbcH
 woh25zPPbF7qyLKNRc2aIIsB67xY3mJJrensKxNh6Qi237Iqd2zHrtzX2JvDNEU/phV6VF3Mag1
 BIotgdOn+n8kpcHn9ywW9D+69aZMdL9pS8wTkSdIBmbdtubzn+ovXPd8WF2bq9FbuxFnqkumc20
 CZZAxNQ8lOo+5xRZ8uvW1kSZHX3VBAX45LpcFrL7I91UaZZjP/VKjTat8Sa6MYQL9AvclMR3wMV
 wtaz+iJtxWQZkM5G7CHzIiUBGjnSb9Ez63g6D6IoPMRasgXKAc/+DjLWJqJJWm/12d/CqHDNEm/
 bjUpQfnFKDfSG8dr76A==
X-Proofpoint-ORIG-GUID: 1B32i6H9L5hcPHwAgHeWWS3sWl3cqMvh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170027
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_230144_866075_FB9AA5A9 
X-CRM114-Status: GOOD (  30.22  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-16 17:57:03, Xu Yang wrote:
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

It may depends on controller's status. I think the state machine is at
Polling after it has run (RUN_STOP = 1) and there is a USB3 device on
the port.

> If xHCI is reset while the port is still in RxDetect, the
> port does not issue a Warm Reset.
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
> Add a 2 ms delay through the xHCI resume quirk before resetting xHCI.
> This allows the port to leave RxDetect so that a Warm Reset can be
> issued, avoiding an unnecessary device disconnect during system
> resume.
> 
> @@ -80,6 +80,16 @@ static int dwc3_xhci_resume_quirk(struct usb_hcd *hcd)
>  {
>  	struct dwc3 *dwc = dev_get_drvdata(hcd->self.controller->parent);
>  
> +	if (dwc->xhci_power_lost) {
> +		/*
> +		 * The port needs some time to leave RxDetect after host mode
> +		 * is restored. Delay the xHCI reset until the port can enter
> +		 * Polling, allowing a Warm Reset to recover the USB3 link.
> +		 * The following value is tested with i.MX8/9 Soc.
> +		 */
> +		fsleep(2000);
> +	}

It makes all vendor's dwc3 controllers wait 2ms after power loss, and the xhci_resume()
will do full reset later, the reason for waiting port status to leave from
RxDetect may not convince me. Thinh, what's your opinion?

-- 

Thanks,
Peter Chen

