Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28555606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 23:07:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W2xj4nM9;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FrlS3AWL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dCidzL8M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BEbYDn1VEqhCBYlLCzElzPVkxFae1pIPqmIkJZl9TJw=; b=W2xj4nM9Qi62p/weyzJZysL67N
	adXZcf4dNqYysX4Q3CVqEHIKu7WhkqXf3mx31tbdujGAAIQDFLSrL92WPJuEas3mzDC+PQdDSP5t8
	cGkc4i2dThl0IJiW9aQaihmozm/Ac11zrxnWNLIUjZ/u+2K3Oxt9Znll7FP6Aw4C0M0X6AIh+KocM
	dHrSCZV9qvOzWpjBzP5JT6LaGgir/KcspwjWPVh5FsESIH5HE40ykyi1M5cz6goSXCUCtmDJjW3Fu
	pPPOFVy48Gutol2wRHSybqHvrhQufwankbwjOHKmw6xLnMZIhddJ8iN1Rptm2qwT33Tjc52a2cXPo
	al3CN3Eg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdF8M-000000097JN-3n98;
	Mon, 14 Dec 2026 23:07:06 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdF8J-000000097Iy-2zYF
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 23:07:05 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6v101319641
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 23:07:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=BEbYDn1VEqhCBYlLCzElzPVk
	xFae1pIPqmIkJZl9TJw=; b=FrlS3AWLHwy789kXP42jfRjVeV0AImwmAC77aUps
	mLDw0i8z2ZhFzBfan+koaVwI6No3E1D8Rv4jfFzkxx5oHMLFNYT8yt9gCNFl1vLc
	WlfKep53rO8dQ90Dud2cpms1GGk59unZ2eXA2ydrL0Rs1R0fHoY2cbrIeNe6m3ok
	w2hpCCZnfloIcjK8cHMlT6loTLWaE5btYkKwdh25NC7PilR2LKfMmThhJX0rAI4+
	5a512Kir+5nYhU3tF6RVQD+Quu84IpRIX5AIxZ5COCX8wfzn0ywdjL5/T+oSmpKV
	zlFza6KqxCGV8JUSFWII8Kz3vrgDrL/A8oDKtsUHDBMiiw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcjxar-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 23:07:02 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so125006eec.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 15:07:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797289622; x=1797894422; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BEbYDn1VEqhCBYlLCzElzPVkxFae1pIPqmIkJZl9TJw=;
        b=dCidzL8MTXOL6UDIgZ+WVwwsW2M8V8AZu8xzgtUe6rUmbnAxApLccOEZsT9R2fCFAW
         YKlIoRFx2IbB4OeynbhMKBFWlr+Sp91e7xG93EnjRyI50pydg/0zA+Ki01dDxc/epUUs
         VxPf6/UCeKuaqq/j5jUon4Cmk5Pd1CHuRdUyiwqIAiFyK6BRf0c7nXX3oTjdmSkgCD0R
         GipaBunJiB0aUHP/w135U/xD0La5Ta7H5ikib1bDyRHSFg/9YYWylZrwDo5ZOnnuNKJ+
         qq9kb5OQt1hwLhVcSGycl6yzP+0D3NPdjHnSv4bwJbdXdSmtoiUDiIXvhbLwpzQGKK2y
         LRMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289622; x=1797894422;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEbYDn1VEqhCBYlLCzElzPVkxFae1pIPqmIkJZl9TJw=;
        b=2zqrjK2hq1nWf9r21GVwFD3XcbBnfvm345y2plBfCrDqfefoP9+ER1vZbFRNP8Sqkm
         XjUeyzymHsXbQzsvgqiMgOyRfF6Cqsub60Su8zmJrqleqEKRI7Xk+opo1jacRIJqbfp0
         qG6yBvanMt11FzaNd4uk6Ljtt97okoOa+3ERPMR0xqkQvli0nZ+f5gAex/85dcWfyLhy
         FRBDr2B1a/7jHJXmTzfBMZwkXH8tPGH51WtohWd5pNfxhqdq2zCiQTTI60fl7ZYcwmxd
         aAaFUAujyFh+ga/xdqV178tQ+Aiblqti5prh0xTNfnHe2KSehadoh/XJsTqdrxnVYqvp
         NDCg==
X-Forwarded-Encrypted: i=1; AL+hErGoQKuKUuYrmxo4Oxr868RwzUHu3rzXvmJz2wF8iS7ku46R/5GBRtuPWllKff0xBhoG/OnAtfei+jnb9VX5ECJb@lists.infradead.org
X-Gm-Message-State: AB4q+uGXrxdWSzcODcPoL91qN76TzSG8SsvhNIZBBS5gfdc6fXsKPLf2
	fhXCVOCVpgX01mGzy90aZ4NpeBP5Jj6kkkNmKabR4Y7fLmDeV461AxTiulUN1vxsqpgQ+eBdLYs
	TS/T/ZOLWmcmZKMohEQrI4ieNb8vGeASzYr0tmVVhwN8Mnl8UrB9teYQBKzVWMlK3J4M8P6LZ1E
	JAZQ==
X-Gm-Gg: AZFdTZdk01v7L6IXcbE2+IqhSqrxrHhOWXCfQOq3R8CI2TOnc/4VIT2cKJkv5ljhD0r
	QcDdinz12Z/u+TnCP/FCfzvFyz5IRwPI0OacqaoLYr9luo4XNpT513lE/ACywnUt+IMdinrmrpg
	JaHyDv/vLkhwTTLSovMGdZ5gN805fq0grXZ0McCibWFmlW2CeDeFWghgdUpF11ywY69MQKexUAP
	fX7xlVDUc4tTLUCF5oP6npIs3wKCKhRqYTJSl0MuU5qu9MTEV4JnTpXhpP64bLOsxtUuQNYEX2s
	Q1kwTaD9T2yvqblcd+5xKc0gvLrEIRH5Q7MVnGdSmkYKyYOkHGyxEpUlEe4STi8c7ebJxgR2fLq
	KkVD6IIETfMxyjowj0bvVYnSUTQ1EkX79xc5T3CgC5PIo0+1D1mt5YAFOlExB1Y5cX6swTDIwhi
	zyh/gIJmNxxNA0dlsLVJZkoA==
X-Received: by 2002:a05:7301:5f04:b0:387:3248:15d4 with SMTP id 5a478bee46e88-38a4074c756mr268644eec.4.1797289621487;
        Mon, 14 Dec 2026 15:07:01 -0800 (PST)
X-Received: by 2002:a05:7301:5f04:b0:387:3248:15d4 with SMTP id 5a478bee46e88-38a4074c756mr268613eec.4.1797289620821;
        Mon, 14 Dec 2026 15:07:00 -0800 (PST)
Received: from hu-ashoraj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm100940eec.22.2026.12.14.15.06.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:07:00 -0800 (PST)
Date: Mon, 14 Dec 2026 15:06:57 -0800
From: Ashok Raj <ashok.raj@oss.qualcomm.com>
To: Vladimir Murzin <vladimir.murzin@arm.com>
Cc: Jinjie Ruan <ruanjinjie@huawei.com>, linux-arm-kernel@lists.infradead.org,
        catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
        lpieralisi@kernel.org, liaochang1@huawei.com, maz@kernel.org,
        kas@kernel.org, Ashok Raj <ashok.raj@oss.qualcomm.com>
Subject: Re: [PATCH v3 06/44] arm64: smp: Prefer hardware NMI over SDEI NMI
Message-ID: <ayB2kVUGPiXKpWok@hu-ashoraj-lv.qualcomm.com>
References: <20261130155506.118408-1-vladimir.murzin@arm.com>
 <20261130155506.118408-7-vladimir.murzin@arm.com>
 <98742f45-9079-402d-8e22-51639b8af7ec@huawei.com>
 <d62b1534-9c06-4b8b-a08e-090a3a9ad155@arm.com>
 <axbyPmJcQVsBsXJ1@hu-ashoraj-lv.qualcomm.com>
 <2ab419b6-6867-4ee2-b8e1-528769966bae@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <2ab419b6-6867-4ee2-b8e1-528769966bae@arm.com>
X-Proofpoint-GUID: 5VpgfzJpmFp2X23-alL0Hz9AMwoqqpd5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA5MiBTYWx0ZWRfX30pZqGP+0xop
 Ze2e/X978u6GfHAKg7uh+8qLNcsT+NFY1SHnMqooDRXADZsFGODyaLOty0Ti7h2vMYe3petgNQ0
 UbjEG1vbP4Pn8uQKX2R1GG/iCaiP2vyjqcGddbu6KDIStYhbSl1dhPyTbIXlFjrAsBFgbxBO7kJ
 0k45mu+LtOWHCRAK0mvATaex1L7aSmykTwW4VFxTFJ/a8C0e7+VoxM+n/brNEKDI21HgBRXd6Py
 nHCi0IUweCAH8Nc8ao0+eWctJ17clBxhQOH8HOVOMnjcJ/HxcRlb0yrSCJdCAQ1OYyy6M5hW1yH
 ec4BY1JsuXMy7bBgQ16JMXs4gGLiwg8GFd/0lJap9CFg1hM0K49dIHTN9MqiJTRQt//Pc2mQu6f
 TJ3VF03Aj68H3sGfxgpuy5yr9GfJKVugHhIZ2dg7ntUwU9d0+XIj/yHtIMGFKh/FcEQkumdIVgC
 0dEkUUrMg45FgSFSQmw==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b207696 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=bDn1bQtxGeHOGAxvqzMA:9
 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: 5VpgfzJpmFp2X23-alL0Hz9AMwoqqpd5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA5MiBTYWx0ZWRfX1hLP95Bsc76i
 Qqy4iIUksT3CN5LG0P4VjdAqDL7rA/qg42R2nIyBtXWs+SLu4UBEZ8wOhADxQvYO6uZexuYasSt
 LwIKa9glwiNn5PksJezlLOz8CVUaXWc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140092
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_150703_778590_AC786045 
X-CRM114-Status: GOOD (  20.62  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 10:29:34AM +0000, Vladimir Murzin wrote:
> On 12/7/26 17:51, Ashok Raj wrote:
> > On Thu, Dec 03, 2026 at 01:56:56PM +0000, Vladimir Murzin wrote:
> >>>> +static bool arm64_nmi_trigger_cpumask_backtrace(const cpumask_t *mask, int exclude_cpu)
> >>>> +{
> >>>> +	if (!ipi_is_nmi(raw_smp_processor_id(), IPI_CPU_BACKTRACE))
> >>>> +		return false;
> >>> If ipi_is_nmi is true, it can be either a FEAT_NMI or a pseudo NMI,
> >>> does what you call hardware NMI include pseudo-NMI?
> >> Yes. By "hardware NMI" I mean anything that can make request_nmi()
> >> succeed, which includes both FEAT_NMI and pseudo-NMI.
> >>
> >> IIUC, SDEI NMI is intended for systems where hardware NMI is
> >> unavailable or disabled. If request_nmi() succeeds, for example
> >> because pseudo-NMI is enabled, we prefer that path.
> >>
> > I read it maybe differently. 
> > 
> > Why can't SDEI_NMI superseed pesudo-NMI when present and enaabled? 
> > in order of priority to pick preferred NMI path.
> > 
> > FEAT_NMI > SDEI_NMI > pseudo-NMI?
> > 
> > 
> 
> Well, it looks like pseudo-NMI+SDEI-NMI combo is uncommon in reality [1]:
> 
>  * users of SDEI-NMI do not enable pseudo-NMI
>  * users of pseudo-NMI might be questioning why they got SDEI-NMI
> 
> so such combo unlikely be very well tested, people could discover bugs
> at the most inappropriate time, say, when system has been behaving
> unhealthy.
> 
> The same applies to FEAT_NMI+SDEI-NMI as well.
> 
> We do not mix FEAT_NMI and pseudo-NMI, so not having SDEI-NMI into mix
> seems aligned with that.
> 
> [1] https://lore.kernel.org/linux-arm-kernel/20261203055916.44468-1-leeonion.muyu@gmail.com/

That seems to make sense.. 

-- 
/ashok.raj
ashok.raj@oss.qualcomm.com
Qualcomm Inc

