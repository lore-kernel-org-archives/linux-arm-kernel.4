Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 617D1606A335
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:33:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=os+XGU6R;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Ngc3KAxR;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mKQFD6Ee;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WaGd6OXT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gTJJ34PBRpGuJqn3dIfr6XSgt68wKUb5i48fpMe8jdI=; b=os+XGU6R41m+9C
	uKWV9wfPjb5J/goSkiIunwnNMtuUYMprJ0F9kr1czi9gpFxW200yOBVde7vNj/AMMj8/w8gvMIsi4
	DrzI89ohjXMyRMlk6T+ryLQXud2Z63aadmo/kMqmFs1XjGnJ988W6sK0UWKv2wx8/hMih3GmOIXH2
	R3Vdw88kN5FnHzpiDoANdfoNpYYTXdgkzBOSulQxq9gj6dcsW+eDWW40+AS9qn9cJ1htZfyHbdcuE
	hmut+TzUdBfdbArFgohwAcm/TgAs5zEQXqPOQcv4emYgGxD+oo59SQOg2vk4xAarI6+H4mG/PRXI/
	Uhu46vqHY4Kie5HlHwdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPqY-00000008ZHI-0jEG;
	Tue, 01 Dec 2026 15:32:46 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPqS-00000008ZDe-2Ef0
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 01 Dec 2026 15:32:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=gTJJ34PBRpGuJqn3dIfr6XSgt68wKUb5i48fpMe8jdI=; b=Ngc3KAxR4KVKw9pmyHyuZ9l/r0
	TTISMoSluhnykppbg1l5mqNsamLkKL8Ux5Hy/btJgZkrj184tMLRRBiiKouTEpbd0rdRKRqzGccsM
	Ra2WPBsHw4RBa8jKwkYFm5zZx/W078nrDU6T1wB4al5dALsXEUt2sYA0SQ+ycfokLg5xaKnjeQNQ8
	w6HFtsZ8E5SDssBJit492eQbgzkQzqDz4KwJQzB+JRkuEzE7uBsJ8vlF01HjVw+lizidLIFlhtwrx
	sW0h+8E2nZjP1PlVNi7CAtmFwGF9DAOEPqB2EO0MdRebd/SE0Pj7jo9cyNk2XyPd3wzIe6BoF2ffm
	JCRkZCNg==;
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPqP-0000000BBht-0VhP
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:32:39 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6whQ1451542
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 15:32:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gTJJ34PBRpGuJqn3dIfr6XSgt68wKUb5i48fpMe8jdI=; b=mKQFD6EePPC5QlTp
	q/+pbTkYUpeJs+Gn5bsybVtehiYVTj+Bxx3c94qrf7o7t0b+MOM5FRP86WAe0k8h
	wykIy3qkFhVTvhJ70eQ/XslZ9Awj14qB7h4jUwoUU/dmNsGU8Olxs95GzezuNOlP
	X0lhiDzbPOUCzw0tixDEBYQE0FKjX/NMfeLmPSTP4Ze5DushjPWVpYRkLOBCiPxH
	gwMYVPipJxTNJXtNttxmtbaYLaWXq6QqJFIusXNQZQf6B1om6Vsp3yeqx51vcLHN
	AdsrqlmvMMfS8RdAlsOgzf+FA+57am0erDaJNCsnjmcQQD0/JWN+aC/CUezgjIG7
	JlMn4A==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts2q3e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 15:32:32 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3846d5f54c1so12916244eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139152; x=1796743952; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gTJJ34PBRpGuJqn3dIfr6XSgt68wKUb5i48fpMe8jdI=;
        b=WaGd6OXTfo3OyRJ39XGWEfyoS4OJ2y1PbDVNXChexVnnNdSeKVjrUOO43OeLzGL5Pk
         Dfd9mx5gGlICo6rvDK7tSxcdSqFU0sfU+be2SGCNn29jIo/CM9nQhAAUIkpHEzx4fRkd
         vDFyWmIyP0e3HOlx2l2mF2tGlzpfkd8lzHJS5j2sG1hbA8uVCBenhTTV5q8jn4Dn87vC
         jgtkZenXtORP1kppucs0JKw2DF/4SAWqbpPp0DV5GZVAF/5axSEnXu8rzpGxEYrDWP9n
         7qVyTYcVvOlwmxyZhW6zXcgMhNno139krs6mt71u8YsoOCL7XresrTiRv6yWKIMR0Ye6
         UYEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139152; x=1796743952;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gTJJ34PBRpGuJqn3dIfr6XSgt68wKUb5i48fpMe8jdI=;
        b=sADJgR4psSwe9M+isejprFK5jRCMUw5AgIGiSiP7jVbb8B9OTis+tRO9J5J9Q12FHf
         Jb5uXdfB5sFBRxKPaJ+BOzOd+Qc2bf5Kgg+HQO1MOUGHqo73Y7c+yVUdqtKg1wdECaVY
         /n3TESFnVCVaiojmEO2GxhI7SbukOwUCUrTwUyKZG7C7QigqEGnZv1X6QJ+u6Qz3/NWG
         Iyb6OrNAPyZk1NGCekc565Hktu9dSDIuuH6P9wvQkvSEIZhYC9T5d/UXHh1fxu763zp3
         pxgCiLyH+cY6yJfnudSf+h5tRKh2owCRkXqpfEIB1s3aaUgP46XI7EDn5tP7vfcrzEn7
         tBTA==
X-Gm-Message-State: APuU4Z/HmAj2K/lUjZ2Sk1SSkYcvIUMZ5tq9abg1/hOlCCxyFu485ckp
	b2+UsOBQsG8JIcpM9qBoUECv+yXFVUZW0f/zsStsq/6myBpavJANra2iTk/h/32rA6FADjW9CV9
	DWCHIY6eRvjD70+SGKsEGmp2/Nj44IxM0MNXS9zliknB6DtdzJIr1bNWewGH8aoXcIOUAIJdVgW
	D4YQ==
X-Gm-Gg: AZFdTZeplbHt0NuYiO2pYGTmjVT6CPLG8YKbWitPN4jomaTAUiXs/8ATBWW7atEhOQu
	mGjyiVmFexDlUiu9t9HZPA1IIypRuOZuCyGG6MlM73K8WPMxrT8ADXX0ORWPnnT6xTD+R0syKfF
	vQTdoRNY/c8DWp0n/WoiW3kwDJmDpaEnEbK/BABZyPKSe8QtDdgXTxXG9U7SLcx8rcoch3c5dc3
	E1NZfa16nARiKVyjtXV6zKoLrwqfKhb9Z5aenn0wO+SIqtngLQ+vP9GbYwAwhTjKNs8aac3Tmvs
	3narFMJ8FudtRUMaoVs3o7wzUFxbQKyGheUbrUd1/wwbHmrtfjsc2NKVaZXA6X/tSbARA6uKAdy
	ifKZQywx3l4keo2DGKIRVW/RCxWt7LSl/X71bsW55BMcwcd5P27HzwjR37XaPpVOJblQtDkLxT6
	7gnw0M
X-Received: by 2002:a05:693c:8953:20b0:386:a70b:75dc with SMTP id 5a478bee46e88-386a70b7837mr28678672eec.11.1796139151596;
        Tue, 01 Dec 2026 07:32:31 -0800 (PST)
X-Received: by 2002:a05:693c:8953:20b0:386:a70b:75dc with SMTP id 5a478bee46e88-386a70b7837mr28678607eec.11.1796139150561;
        Tue, 01 Dec 2026 07:32:30 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:29 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:35 +0530
Subject: [PATCH v5 05/21] arm64: dts: qcom: monaco: Add GEM_NOC
 interconnect for adreno SMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-smmu_interconnect_addition-v5-5-4d22c4b85e30@oss.qualcomm.com>
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1132;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=3LI0tNgS2HRpXGaYqI5/XtulUI7reck8jxOfAKcEdvQ=;
 b=f1URGPe/tAeEPTHFg6VqR3DofIYe/YR7Iql7n9xKYVLAi4odHfDFu7WYEK/K5KSQ4QMK+jxAI
 yeK3gA1rMIXB5Oa5Ro6F1clMdPsaCT+oV1OLAdKpSYJoWj/ssTgELpa
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX0o5Dnutjq0Ez
 fU/tcSfgc3fJVLWlJ1ItzvNgAVfb+DvXZhCD9pIn9pnWWhjEsqW8JRrSgMrVaFuiCiUKLEn1Ddi
 ayhgUWc0t+J0GEJJlx05rwNr0ZjL2bRriSFNXvLmsRFtpxO+kR0krKI5PpxRkfnadSneXiN4NKe
 MGC2UMBRwEmtYzRGSyQWcleQBuGtMYu+A/ENgd6dLcDxxAvKT9b+DVG2QVJRPpSrETMbtL8BeFt
 tgTTNSCZclFnyOpGV9ILcM8XpIylHEGT7FM3MTSEbGnavKa8g/l8Jn2XYYEf6qtNW8TGYJYk/MH
 eqRPpj3bwNfFNrLokjIhL/tJeAHrsPtqbQRuFqR6K7sj1tFAINsusM0DnKQFLXrKN4fpYvhKkfJ
 CkQTRrmhd76M0wJYnk/5urV8515Ax5MW18miBPhMiPvRMctPyUvO7rYHJhBW3zfryPqD6ex/E8T
 DJUKePVTE8UuNJ/K4rA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX8It90NwLjP1U
 xVYZpwgN8GHSO/28dmOa4aMYYQBFONZ840dVJs/le/mcsAblICXE372tNg0eLqPQNkwwWBcc1b0
 PKefuQd00xJa90IRdWWBDQR9rqgDXPE=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ee890 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=EzTgQT2ADBj4VUy-sZYA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: aCt1w-zJHsP-FrueeTbNFVNgn0gr8nH4
X-Proofpoint-GUID: aCt1w-zJHsP-FrueeTbNFVNgn0gr8nH4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_153237_736468_7C184846 
X-CRM114-Status: GOOD (  13.99  )
X-Spam-Score: -0.9 (/)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Monaco platforms, the Adreno SMMU requires a bandwidth vote on
the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
are accessible. Without this vote, the SMMU may become unreachable,
leading to intermittent probe failures and runtime issues.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index 3541313a79bf..13214aa77279 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -5113,6 +5113,8 @@ adreno_smmu: iommu@3da0000 {
 				      "gpu_cc_hub_aon_clk";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		pmu@9091000 {

-- 
2.34.1


