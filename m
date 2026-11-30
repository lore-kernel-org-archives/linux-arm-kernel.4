Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F76606A695
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:51:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PffaTGkj;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nwo9AGYX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fERamBp8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qQhUWNad7HkooiVejMkYtkpp+OnD9CMzX6b8O/CPil8=; b=PffaTGkjduIUnG
	KkymC4vO52dJiNFI9be56o395yXm3v7Kud/q9kYNjbvGpp8my9s99kgi46wYFn2vARkJdVZ/UswZ/
	36Psjit3EpkXCiTC+C0eHvBbb3zDZnKrhggeetCORoSMt+aLa6ujOIhxMrLuxSSJmXN94ZBaLclfz
	L25Lhrg8wP8ZWPro4Yot+Vw+R4cRn9Xd7jLNdaeVs46hD9GfE3fLPJvSfEJUVGqTHZGqqDB9up0WB
	ftrjsiXECn+U6gpzIRR2F5GiOdzJSkaHNNikOipdXBr7/yw8Op0sExfmDLVCAy5/zDLea1KrG2MYY
	qNIYIos7b22XRLAjlL9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy2G-00000003zU5-3M8y;
	Mon, 30 Nov 2026 09:51:00 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy17-00000003z3U-0j9l
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:49:53 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UrCv2612602
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:49:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qQhUWNad7HkooiVejMkYtkpp+OnD9CMzX6b8O/CPil8=; b=nwo9AGYXq0vnOoqc
	7kGLlGJZ5gsjrGvszDolWncKd2D3JnO0dqeNoOTD/Wc0Z0iJcUAmc3480EgdCveD
	ACsiBwYlh8vcL0mj4cOCndP7XmccVEs7JPYCi0EiLxMVjK8oykaggYsLOxxox8Sg
	mN/jbZHa7mOvtL8pTPyg1jCMSpb754eURLI2U667+HebA/nQsWYQImVLyYFSeQpB
	8P+ybwuujP3dy8QJEhFMOezH+wDmIBHldL6EKB1U6kMQdaZ4ZBKztewUHdzsLvfc
	+ERPHt005AFTy3IpMHikCQfUUx5jaD8hKLRF5jQtX5yNsuPC0m6gRvYqBbGB6NTj
	xYGutQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qus2e2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:49:48 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d2d54356fso29630511cf.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 01:49:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032188; x=1796636988; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qQhUWNad7HkooiVejMkYtkpp+OnD9CMzX6b8O/CPil8=;
        b=fERamBp8RVsRYKRTZ2QCFAKNTTPvga9m9LSLQxAjqUFmIGshzwb2OEnMHjsaU0Ubgi
         Myouk3JTTV/BO1BxEmW0jYyx3qa/il2znvdV6NPT8Az9h7tilgrFRVk/BxOIdZg2WInn
         GGh+bkpKX0ypQAsuMUchlQmcNBGOHDj1I7i0J9xn6ybu7Wu0ep/x65F2OZvSho5Pb09M
         vgaMtgnN2xyzmwydQLVWcQVUAGVV3+2KbtsiaztybOsslzqxm9kgpShNL7dC4RLo4xI/
         eg/bUCmvjrJbzmH+z1Gzcts+cMlXkbroIXf3edr2ytrFMG564GNx2cIVZVVA+8uBrzUh
         X3LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032188; x=1796636988;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qQhUWNad7HkooiVejMkYtkpp+OnD9CMzX6b8O/CPil8=;
        b=kLGeqy7QKrrkfJq2nnOBtximtiQvF0EVNDyzlG1Sw8HUgwzUt+Az8bBbNSAIb1/xl+
         qwHKvu2+DecQw8rmguas7dX9RmSpjkh6i7yEXa88H7DWYrkISTGp2xMn1UR/KS4OlGwQ
         K+/FagxFfJjISDHSgfbPwFg0HqRnnCJTVzXr7D2zN2SxXAVJHzp5pxsz1eFUHvmBXf9n
         Dd4Soy+lxcO3P/CeXIDztwzNDK1LfuyurJVZUFyQH/KkvAsFfaM8RhUW3At5uovj13kn
         f3LCm12Mu+mo23yTmCd03WkzdTfNmpUkOaR3PRY5w0XJH/ybtR0UZIMDIVSGjCSm8cDi
         IuzQ==
X-Gm-Message-State: APuU4Z8mzKLGdCF84XP3fyaLUt08Kmg4sfOYUNwhBXVrrrJjEMDUrnL+
	ZBS+zNAWEQRh20Z8GJtoxy8L8yTiZUMITtOKEcOkS0Qv18iPAVsx/KxSShblwqVvWLGcIcaBiQw
	nYuTwjSj1m23PObKWI3EJMmgae2NPU1sTWLPEMcbkhXkUk1askb/fN6Q7LvApuY/unV0RsS/Ng5
	PpvA==
X-Gm-Gg: AZFdTZezfWP13FDUc0ruaZ+iQtUVSbrHoSDeMDxi9h3HOirw92RS77xZ71YL6x1mGiC
	bZp4va2l492BKQYpdw8lZaHG5AZ3r3VgwgyNYMpTWl5Y/DVJ33uPC72ZawonvECzPHGkB4pHjjr
	4cO9oDctcE0+NVREeUa73JQKpa3rMlVrs+vImr5IyxqBfOK5RPNOws44IdSO7dqS8+85gJyi0PG
	ViKU1YvHOSua7ZNJRVZshkEI9q1HoMhNba0flVrScID4gPb/e+ccxBtbfXSNGlzPN2PfVjvFy29
	wnBpArZ+vxglrXoOMPRZRwf4CjmfTIxvDmC0wuajd7w4IfIWS/gx+vy8a0suLie/lgHTeI/f1IA
	V57YBhUBi5eyPHdHuSsk8N476Oe9Q/HGZ4Gwp34/YaCUeA5fG9mkyd0hrSmhyixXRQtnl8qE=
X-Received: by 2002:a05:622a:e31a:20b0:54a:a0ae:795b with SMTP id d75a77b69052e-55d76a3601dmr557177651cf.3.1796032187829;
        Mon, 30 Nov 2026 01:49:47 -0800 (PST)
X-Received: by 2002:a05:622a:e31a:20b0:54a:a0ae:795b with SMTP id d75a77b69052e-55d76a3601dmr557177311cf.3.1796032187418;
        Mon, 30 Nov 2026 01:49:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm160251366b.26.2026.11.30.01.49.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:46 -0800 (PST)
Message-ID: <5b3752dd-5c08-40df-b197-c418e97c6e32@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v4 09/20] arm64: dts: qcom: sm8350: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-9-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-9-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: MzLYLa4K4wrscsh5pUeo6dyDUhNdtxmm
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d46bc cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=XHo9SNCbuCHclOXYq2AA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX+TAsVM7If8D3
 aBjzwqPYuDq3vSCM74Z9k3w4qHxmV+K2M5nodq0eRCCQAkVXvJABZpZBqIG3cPNwEjf1qRhUIts
 GliVZArrdNBtn3/9UaCkEstatHqnm7ogVVl92cGhS6F6/9izVnqYVxQyRpqz3nXsGa5XBVlv9So
 XzkkKx4MRImFHyJjiWiIUI3D9/Ma5sBQ1Ba1WbttY51aD8qTphGShByYukWTrn+Q4iIYI1AXXyc
 hTOjGyErjCzDHkISH1psUfzUL19yO2KivwIcPN571Gdk+x5XkS1FUSmEaJ6zmVPiBLba/r7aNC6
 20GuUEoYIV6lhLxXeObBgV3VfB2gBJFNeDDlD6nW28wQUkY5FIdqi9+FQO2x8uuXohgI3lhbj7E
 G+7hgMHCYKODIHuYD7J8J4eoYsIKeJN8V1m+bs7Jaw3N3joaDfWff41szc8psb7AHI6qFR2yGSn
 QbSd5yq51E9i9MeKdmA==
X-Proofpoint-ORIG-GUID: MzLYLa4K4wrscsh5pUeo6dyDUhNdtxmm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXyugB47fNy9HP
 JydxZoUhBlNDOMSPqEoRDdz9l+ALmYV4fCA2Z6OBAHrMUx5m3786JgvqCjqJ2+10Lo3Y8Kr9vyK
 4NBdSwpaUxzUPlSP3ISAVhvq8fzoZ+E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_014949_223317_1F666505 
X-CRM114-Status: GOOD (  11.26  )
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SM8350 the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

