Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE3A606A330
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oHc066pf;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kipAgENa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BNZ/i+Gu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8o+xgCTbFJQeygMix3nWDdKi/9C3GksgbgWTAHTI2KA=; b=oHc066pfKlPqQc
	Cuh4q6Q5k/J417T/evoCuOX4TCRiEgM6/jWhHsuc/4VHVYYRF25kKNXtRLS9L5q1zYOrePxUYXFfK
	0X/p01ysPCs7LKk3m1SlEnL6gYdZNto9lQdhW34LHm4zbXpwUbHXkyGsy5YI6qvISOPILnoAl475Y
	z7G+K5f9u9+sLm5i17umzvg9cjmfcemS7a5wH36iYV7PY/euT6/5UzTNvL68zYo6dcrYZttA95Qze
	rDWEqX3IYRPVV2M66uYfGLO6V8trdgDijzmfi3OU5APT9yPWKk3hDv6oPVrryBlb3132W+ug97oXe
	qh0DXt+x+68joRUMjtOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbd7Z-0000000Exc5-3XON;
	Thu, 10 Dec 2026 12:19:37 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbd7X-0000000Exb4-1nVO
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:19:36 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8YHXi513247
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 12:19:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8o+xgCTbFJQeygMix3nWDdKi/9C3GksgbgWTAHTI2KA=; b=kipAgENaISJLSI5Z
	vxHyuuwLegpMeWPTz1CDY4hSLInP129f7py0HXtpe2W+O84dPcsxl5ehqlDLVzKZ
	kcPFvNkgEP1cnOr6zLB+vum/B1WsaMW63VacbMHzUb4IZfKFFPRPgM0Lg5aI5Kck
	kAL1Zk6pQf5r2vWpu8rJ0nSauBQZcA8xt8kftj5hWnnhfNqv3DwH+3pfIWkezMHS
	BaUPKbAsosAwLgl4d4RR6g/Le9bvjtaEwT2ESY6FKWbwkbR/hV5Re6iUzkWqio4t
	QnsC7birU4zwBkN+l2kl7QKu2E/45jvA/gPh1t1a7B9QBxn2wg+rg5/96Byxy6vc
	vIQO3w==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k3ptf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 12:19:33 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9906ce36960so22691241.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 04:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796905173; x=1797509973; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8o+xgCTbFJQeygMix3nWDdKi/9C3GksgbgWTAHTI2KA=;
        b=BNZ/i+GufIfqCNXEHPIHgrokaJ81CH9b/rVhYb1WCdwT41zuEu5tRoqgIYHtKIrOXZ
         SlupQpDFF4WUJQgPsI+4mOmWe0lw8KwwZEY0ErDe8egHjGM+ciVBNybdr9r70T0plrOC
         4D2tRvQBgP+tEWFGjk746+lRg23OxmcrLg0ZqH6oJdccDbKIj/0JNGGzMWKNt75NwtMJ
         6KxxrQHzklMOg4MDaFtYmUOVI4NPcKJMdt0V8lJGr4BuNG2Fk+J5HvQttlVHAh+kcITJ
         1wN5eXnNip6/pY1ZlaZCfctuSbqwGYnG8U1G+dvPPT+iwpLB6s8Ie8xCZ9Cvx7AIUeLk
         gWHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905173; x=1797509973;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8o+xgCTbFJQeygMix3nWDdKi/9C3GksgbgWTAHTI2KA=;
        b=V0WzJRMv66gctu9s/stkjHWPdXTHtFkDsJsuC32kuT5gfZTRAvXFjvKpDfKGQC7cBU
         b6JfUuVyS3L7A2naft2hsaMR3jxT/inm2/1H3YdAWXA2AZP64LSpdTZ8RtHqhckJ0b0U
         qFT9FuX2hCkQN010tgeht3y36hEOdkoYJJizYovHDmxu/w74j8aqxt0QD1Wun9mIEAYE
         L3Xo11BFcJr7RDr9BrsqrlFL33lOY2bgs8bO50rHcliVbvKCMdSnyQRWI3CcukC+DeuN
         p+WFsZc2SXoYnyIKvDt9eitZ7DC//c5UBlMLBgXIKVNP3x388R5txFUfNDi2mYcVJSSj
         uayw==
X-Forwarded-Encrypted: i=1; AL+hErHBoN5U23ZXsRVHFy1a4DxTHXZtOJyMo7HvQFdhFct/aMLZGH2ug7dBTOw7KUR3l6QdJzOKkNHi7U9ZclCNtFoA@lists.infradead.org
X-Gm-Message-State: AB4q+uGAMJv5NDnLhxY2Y657g9OqDeOHQSKDjG6YEhrX428WxtNm6X5l
	Xx5CZjuqrlesoe6fs3V/i+FlnEFqNo7QcLbGLLexxyX4ltN0nzMt4CieH4kwauQg0v3b0KSSRGS
	M7IHwrGLpRdrWneV29QVTViyCirqvke+UfBVWMTU8kwWnrWnY6J4PrDeLZOEkUOj4/4vB+a93hE
	l/2A==
X-Gm-Gg: AZFdTZdSquag1wKucIXU/hgxfZB2S2Tb+A5iRsK/12njnQgsVDAmcVHURwUyblZwOif
	DQdbT8XnY81Zz+SrYXqKMbzFrLtQEc9ArbtCX00Plu0f2XtdWvXe8CxvwAUOZjdVqGhe31ITnQj
	hjSKEBUS7Z1KuS+4XqWudldic2VkQ0NHNneM1QHocatAAsLRYvG0lOqePViZxJckYH7eQIY+s5I
	WO88gAr0krOVaf3vuzOPhDK2R5oTXTguE81N2oGL26g3XhrMnB4N14LIfr0H2/Idy9KX3MfO6Tq
	1pCInKAtncPRepJ/xqAbJ1k64XzZ9reaUGq14aA0vOPvlBvIu3LgCFhGHTsVdX4qxTAHjih4LfG
	PHorSdtUd0ec6jVBYOmcyFMcqVw8QxdANtxFvWF8+conGMbeqtRR4kvAWApJ4T6MU6N/K9fg=
X-Received: by 2002:a05:6102:6fc3:b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7db5018cae9mr3042955137.3.1796905172996;
        Thu, 10 Dec 2026 04:19:32 -0800 (PST)
X-Received: by 2002:a05:6102:6fc3:b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7db5018cae9mr3042936137.3.1796905172537;
        Thu, 10 Dec 2026 04:19:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc70e0sm183145466b.22.2026.12.10.04.19.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:19:31 -0800 (PST)
Message-ID: <00a3e05d-eefd-4fda-89b6-36b6148fff5e@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 13:19:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 06/14] thunderbolt: Consolidate domain and NHI teardown
 into tb_nhi_remove()
To: Chunfeng Yun <chunfeng.yun@mediatek.com>,
        Mika Westerberg <westeri@kernel.org>
Cc: Andreas Noever <andreas.noever@gmail.com>, Sven Peter <sven@kernel.org>,
        Yehezkel Bernat <YehezkelShB@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-7-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-7-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ppB1aP84tldZVQXp5WU9ewgDIHHMi6rr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OCBTYWx0ZWRfXyuS4iv4cXZW9
 A6lLu2B0J307JX71fn8rpTufsWD7wkKpTxHAUD4OYtIOsIqzDrrG4FIGR4QQMOLk/XLcivfo4Io
 OoTx+pW/3IYx5eucwv/dxZx7km4dsvQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OCBTYWx0ZWRfXyT38L6Yyi4zf
 kP5DK94/9irJQMMzvF2B8fRxaq4l9dS2yQPCwTOxv5du9ZwFOpzxEQpjXOkQdNg7urQY1lV++M4
 zHFzjVd5KsZJhNiyIOlmDCSbqfffJbpRwwTFnieJDXEFdleTsEJSBNgqmRBfrnJYvzZrbgfw7LL
 Qbk1oXLOPjRLLKXMrYQzXTZXBdn6dGhib0B5FIqkKkjTBZ25Fh/YryCfGl3DuC9zNMPJkXp1MbF
 7LtN6Rvp4Vc8he5o3VJECVBhum3E8oLOGnhFhDl3Tz3PBecEpPS7XexzYWEru+E/YG0QClWaQl0
 j7OXgvSAGigrR5jiiCIYKuDkKQRDDM39bC7lhP5kqBMAIH/Tl/dWfIkmCjlCQQ/ygHZn6/c7Ndb
 iHor72QQKnmIXrFTikM3nWRHV3JZwUSWwR+wmVOpftr6G8HCT8gnLkBELpz6A79bzOGJNq8yK2Z
 0NTWxpLE84N8cEGoYwA==
X-Proofpoint-ORIG-GUID: ppB1aP84tldZVQXp5WU9ewgDIHHMi6rr
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1a98d5 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=mpaa-ttXAAAA:8 a=z8MidYAX7OwNVtnhFbUA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100048
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_041935_590180_F107B3FE 
X-CRM114-Status: GOOD (  17.27  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 9:33 AM, Chunfeng Yun wrote:
> Currently, the remove and shutdown paths in pci.c manually do several
> core teardown steps which breaks abstraction symmetry with tb_nhi_probe()
> and exposes internal teardown primitives (tb_domain_remove, nhi_shutdown)
> across file and module boundaries.
> 
> Consolidate this teardown sequence into a symmetric tb_nhi_remove()
> helper in nhi.c, and make nhi_shutdown() static to nhi.c. Backend bus
> drivers (PCI and platform) only need to handle their bus-specific power
> management before calling tb_nhi_remove().
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---

Sashiko has some concerns:


> @@ -568,21 +568,11 @@ static void nhi_pci_do_remove(struct pci_dev *pdev, bool reset)
>  	struct tb *tb = pci_get_drvdata(pdev);
>  	struct tb_nhi *nhi = tb->nhi;
>  
> -	/*
> -	 * On system shutdown/reboot force a host router reset so the
> -	 * connection manager asserts DPR on connected Thunderbolt 3 devices
> -	 * before the router tree is removed (see tb_stop()).
> -	 */
> -	if (reset)
> -		nhi->host_reset = true;
> -
> -	pm_runtime_get_sync(&pdev->dev);
> -	pm_runtime_dont_use_autosuspend(&pdev->dev);
> +	/* Restore PCI device to forbid state */
>  	pm_runtime_forbid(&pdev->dev);
>  
> -	tb_domain_remove(tb);
> -	wait_for_completion(&nhi->domain_released);
> -	nhi_shutdown(nhi);
> +	tb_nhi_remove(nhi, reset);
> +
>  	nhi_pci_release_msi(nhi_to_pci(nhi));
>  }

Should pm_runtime_allow() also move into nhi_pci_probe() now that
pm_runtime_forbid() stays in nhi_pci_do_remove()?

PCI devices start forbidden in pci_pm_init(), while non-PCI devices start
allowed.  Leaving pm_runtime_allow(dev) in tb_nhi_probe() silently
overrides userspace power/control=on on platform NHI devices (commit
"thunderbolt: Add platform NHI driver"), allowing runtime suspend.

Also, tb_nhi_remove() takes an unbalanced pm_runtime_get_sync(dev), so
callers must keep runtime PM enabled on entry and drop the reference
afterwards.  That contract is undocumented in kernel-doc and contradicts
the commit message saying backends only handle PM before tb_nhi_remove().

Konrad

