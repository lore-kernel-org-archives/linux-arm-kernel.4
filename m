Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA9C5606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 10:32:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dBa0JfzG;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Su2IKbB5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YVNXBfWf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=X5byt3vClgKo3Uo18++kZjxhn5Scvy53mdDxbW/Irt4=; b=dBa0JfzGReWi0muAnUvFvI4Y7I
	sw6Ky2t1aac4ZSRBx69dVnbF4ExMnd4wIM1Q9En7DyzNFppGaYFlht1vBEEUA7Tg6J5d0/AXfI1i/
	SiCj6eEf85sfrqVZteqkAUhU1Ln9NXuU1QDSMknNory5yxiiU5Wf6FMUMFqiF2w+etzOmB5Pbw8Iw
	sgoOehTCN0nzUEh4ObUushnHySBc/R5dYXTlu62bcJj1ZpbRbPd7tf12b1+u6Kv1bVbwtI7h8T5iC
	chUAhNE6CIGkvSIhcoLlMZp0c/WpSRZ326eztWyge8pD53Ws8Clgm28jP3fdtKkZBRrZFA847vHc3
	dBR8YGtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbRS-0000000EZUm-3K1B;
	Thu, 10 Dec 2026 10:32:03 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbRQ-0000000EZU9-0RAq
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 10:32:01 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA69Bnm4013286
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 10:31:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=X5byt3vClgKo3Uo18++kZjxh
	n5Scvy53mdDxbW/Irt4=; b=Su2IKbB5La4vO0Adb5yFcBT5N+L7+n7OL6rBvoGF
	0My1PwT5dNyy4i31aKX8hwRMgqNOchqO9rtgy1aZC7r8C3ZOdz8p4raZiq41XaW5
	yDKYWJsJxf6EsD91ZmzLCkj+Q5i3ZigS+52haWfSOObR4xtVmDhTD31z8VgBEK8z
	o7cEF7naGpyiY3Xd468aFTjR7c2gsxV+kAOUHYe/ifR+6MeTCUF1pQ1585MRaYWM
	bKyqefiM+jsnw/g9ZXRjdeKpuoJFJzk2T8uof2In18XvLdh1FnMFgle6Ym0WD+GH
	uvjFwnbl5/4ramvqUW3JFc6mJ0WgLFvJjfiXnTYzxBhW2Q==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje8xxp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 10:31:59 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db153cacb6so271059137.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 02:31:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796898718; x=1797503518; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X5byt3vClgKo3Uo18++kZjxhn5Scvy53mdDxbW/Irt4=;
        b=YVNXBfWf6lY/dWXw8PId9Oy0yfhv7GZOwg7iemlEhziD+aDjF5JOHIOPWQKfUO65O7
         UmhFxILTmWBVhp3h6HU9LYvVFsrj43jVP0aW1P3exuwJnNP4Bky52T0fsf/gmIowaTlM
         MQayiWBwx3tWncRrhs3VeoBu3lumTOv6kTXGJDbB1HG8otZ8f44OMiuixBanFJVKiaZu
         oo/CmJW5jSyZgWc/mbWDQjh09Y/2nLq4OssT0oEjSFN+F0K9anQXaGHbGs8EL0dkiiD8
         KFc70W+RxISUzTBMZNWgSpDhQP5OafQ6n9nOF3MVU7m0Q6gZLShdrbDszw3eIHL/wxUB
         V+7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898718; x=1797503518;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X5byt3vClgKo3Uo18++kZjxhn5Scvy53mdDxbW/Irt4=;
        b=KJfc0/QzrDnmQEy21MUM568nREgqa4UDdypvyGtxZFPGAUhF7afH7OUtQvjg2w77D6
         qwtbOKF4LsxVdYoMlv2IkC+xrBbjL2HPZq1VyXeGrVueKjVuJrIRBSSOttX8H786pIpE
         a/C615ClLbJPlebzxWOPLsoRgsg0lBDKiwsGi1CI1XdM5i35hiLcWghahUqBv++shk4r
         bj8JQ4ICz8J9QPuawgJ7AesJPC6NYdTh3oX6+tO+XyhSHox4Z9fo+K+hK3LR52kIvUq3
         NYOjhxfwaKD5/1WPyCTuqIe2FbdYvnc9OaV2z5ltTqtxlUHCJkKEDrGFuOV2hhIShaeF
         JcRw==
X-Forwarded-Encrypted: i=1; AL+hErGWiw20pzAY6gC+C3sQaIh/1iCu8iWbAwFVFJViTAwEGaNuYk+okPL0HoneVjwqgmqm+9ogSDhN0qhW6fjNPA2g@lists.infradead.org
X-Gm-Message-State: AB4q+uHMtnwOO5EPzCtgWAkDjPAMO6iVaM5Teif+yAm550ZaN0VzZ7Xc
	HmPduCzp3uXeuRymDRK023IZaE+xDWTC+p7/6uxSzOKrnXi57TzBdmtdV4h3mV+TDhbRMDFs4uG
	xUgDCRbOfNwDA3k5dspR8j+1HP7HQUfd/C8C+lgbexACaEXMfKEhRrYC8AFeDRu17k/aD4UB27d
	kkPw==
X-Gm-Gg: AZFdTZcjNggMVNO34ce9oq/get/NJYt1HA6ByZOfbwVP+I5oKiqntkRylbx/v8PeCSw
	7tK9DOH586xZWPjB+2x70wX5VgrQreRTzjXkl8wt/3DlM9NmWFqxUxR+zL/KIe9LQqhIHFufr3Y
	xT/Lz+Xv8RqcIk6XWIZHCpIZFQsm23uV7ZF916Cp1eC9y7879bzy5ooKBnXtgpqlShyqW2iovkh
	kafFIEUOVRajFjp2+ap2I8OROWcLudi7pOtRt8qP1tifn4PlajYZiDI5IeKnt1fBDV/umKDHt8b
	uZtCgLJYaqwFNr/vQoWSIOFV4a8632al6MtVw8ZEtjMQXFO5a3/FoZ2oa65+o8/zAuNH5dxSuQ6
	F9ykgg6lqbyDpubOfhAPymaDpczJpWklxNo30eFA6o9TePV7DvG5JqHM+DAI0+9TLInTdAg==
X-Received: by 2002:a05:6102:6f09:b0:7db:1ccc:42dd with SMTP id ada2fe7eead31-7db48ac8f5amr2634291137.4.1796898718418;
        Thu, 10 Dec 2026 02:31:58 -0800 (PST)
X-Received: by 2002:a05:6102:6f09:b0:7db:1ccc:42dd with SMTP id ada2fe7eead31-7db48ac8f5amr2634273137.4.1796898717919;
        Thu, 10 Dec 2026 02:31:57 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:7d20:e20f:a77f:4ef7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0291f1608sm12439048f8f.40.2026.12.10.02.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:31:57 -0800 (PST)
Date: Thu, 10 Dec 2026 11:31:55 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>, Peng Fan <peng.fan@nxp.com>,
        Pengfei Li <pengfei.li_1@nxp.com>, linux-pm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 10/10] thermal/drivers/imx91: Use
 pm_runtime_resume_and_get() in imx91_tmu_change_mode()
Message-ID: <axp_mymRyrg1-cyN@mai.linaro.org>
References: <20261203195529.3063246-1-lee@kernel.org>
 <20261203195529.3063246-11-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203195529.3063246-11-lee@kernel.org>
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1a7f9f cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=NXT0im3LJDLon-yWyvUA:9 a=CjuIK1q_8ugA:10
 a=gYDTvv6II1OnSo0itH1n:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: cbTiIi106bkdNIlvVA3N-VXDvoazJbue
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MSBTYWx0ZWRfX3MpFDyeeESXm
 A3FakGesMKaww6kpHpSVWcFoOz3CwA/RIYIwZUDr9rNapws3ehYi4nA7ogGjRHLFBh1tmKEXZ/y
 Lfo9oJ+b9SjLs+b9Ke5vyiFvDn5sqCpHlAZZHMwTozcXbp8db7tdZT4InleAIauTReg+p4TY1fR
 pM6GCsUNe03rHyqXjmHysp5MDwUB504rfNJ8Mv2P2zp9uAb44vhu2zGLm5KsCL9QVO0tR5Qgkq0
 DqbBq6pihR+2y49yH3KMUD/NWahV5Lh3KDP3yMGJV84QRbZT+ABeU1kHT3KtyDSTvRVhtw9jepc
 j7ho38twUsmdzkAYpthFaw7giLOEetxIGyeAyNAZcwnCicU2wTZ0+OY4bU1BEvoxhWkVo19gJN4
 MOOAwJkVmU5dlKdESpB7Jfz0u3/yoYuFI/ZXFi7ZcAmGFftc0cbBYbqLFXF2/uzpd+3X/a053wU
 FN6A6NkfpZpZiRAB9/g==
X-Proofpoint-GUID: cbTiIi106bkdNIlvVA3N-VXDvoazJbue
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MSBTYWx0ZWRfXymqelrEofzLn
 2qAXwhCEZiQAZB1ax5xYJGnfn+XTAEUZt8ctPOpTD20sTWcETcifekFdXGP687bkK5ZybpL820L
 a8thUDU2hoWt2LmTSoNrEdZNrcbdAqA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100041
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_023200_222538_B1DA45B3 
X-CRM114-Status: GOOD (  12.92  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 07:54:21PM +0000, Lee Jones wrote:
> When enabling the thermal zone, imx91_tmu_change_mode() calls
> asynchronous pm_runtime_get() and immediately writes TMU control
> registers before the device has resumed and enabled its clock.  On
> error, it also returns without dropping the incremented runtime PM
> usage count.
> 
> Use synchronous pm_runtime_resume_and_get() instead.
> 
> Fixes: c411d8bf0699 ("thermal/drivers/imx91: Add support for i.MX91 thermal monitoring unit")
> Closes: https://sashiko.dev/#/bug/linux-c0418783-a24c-4ee1-a794-72b47eb4dfce
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Applied, thanks

