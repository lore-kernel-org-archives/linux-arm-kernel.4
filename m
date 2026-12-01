Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A41E3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VUK5z1k6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=hpjY1WK9;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U1Jdcllf;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OKtbR1Vf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PrUWjWWqqo3ALznTwpERUoyYzJI8hQFmZ4NiP+o/xPY=; b=VUK5z1k67b4Oyb
	qSTMCWbWcT18dxopHhLdvdH+0/oYpxMD02JtgevtL4d2B1veSOB8C2K627LAHrZJmMQr+X885Dp4j
	XEgT9AnhNOzpAGL9H44WcjXav4Gy4A1ElNThKRyzAmK6OGdv+ohGNeZlzUkhf4mWaRpzDZlEKgZ5T
	TcpihtK72a8X5R+uOgzrWlY4f71jl63Kn4THTzIGojglLR7eaOmRcltS2/X7OIjQyTQ8Ooq6/Ows6
	5h78/jTd7Je5q9YeHjpXUrv3nN9cIYtWu1Elv7P1xmXRgyOcOK8qrP8WZepB+HP5uhaLqTHiUvBsu
	aPusyMM56LZsKrSoomow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPsT-00000008ake-0102;
	Tue, 01 Dec 2026 15:34:45 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPsB-00000008aao-0pXG
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 01 Dec 2026 15:34:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=PrUWjWWqqo3ALznTwpERUoyYzJI8hQFmZ4NiP+o/xPY=; b=hpjY1WK9V5sdefL8z/6QePpRhx
	qhPHAo17XwYqhk8OTSA4szDox0BC1CTbtNnYIahNZ/lz4atyM3aAFbZRSCluhvNDtHuBSpWqT6Wx7
	MkzbF/VAl+oP/WPvVVD8lGm3XyYc40ZGup1tzJOTfscUdb+ZIiNhIGQVq4ec9WwTLLZiZibQaoWZd
	Y7u8deI/HNNTkwSlVySygTbw88Ery9SaqbOugoyG338ZjVrpfJgBM1rXE9TMhEC1n54OZzKhXFL4S
	Zrh3NHrMH36za5JEzQzvAtBCYV1OYY5A3MjV4imSZLpMrKUbQf+GMl+2h1NnvKkwahnEN+H9XPTSc
	Z94W/Dbg==;
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPs6-0000000BC2O-3s5c
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:34:25 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6ptR1079487
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 15:34:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PrUWjWWqqo3ALznTwpERUoyYzJI8hQFmZ4NiP+o/xPY=; b=U1Jdcllfl9nLbESK
	wB9sZmo6NdzEyoDSeAWSLqHzqIaOe/ztjp3hIEXAQcBQJ7GHjT/YgDRTRnHFAk9s
	P2uR66gFjhCN/Bv56q9Kfw7ONGZ+mVvXlUBtuJ6zDQpxMPnzZF74l6u6nNYLd7Ee
	fP6yLb20j5UJqUb/t2ZkTRsr9ZrBQINKcncfrqF6lQ4Fo/p+6YqVbd0mJecfs141
	KqwSN8CWDGvXikJws1jqRtAy4KKBdq2LXrA3/adeU/ZpK6y4F+FqpSPdziSUBDTV
	fgd9fzqYvOHlCowpM4DQeo8UlgMxR/HGvapHHddY3KkURwDAXavh7sCiqXaL53Fi
	rPFx2Q==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth2h2s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 15:34:19 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso13857064eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139259; x=1796744059; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PrUWjWWqqo3ALznTwpERUoyYzJI8hQFmZ4NiP+o/xPY=;
        b=OKtbR1VfiMwPIsCa6pTzAhMIs/BA/sK7j1TNFF0k68nyqElL2iFocggL66wVsPnDir
         OrtcTP8H/smcniyoViQkDJZy/PnlSpUjIJnioXfN1lpXAZ+GIESD2t3tnorgatmEVwhh
         /Togaij/rQBp+Upm+V0D+5SHnOGFDBnYDvx0IcE4kYaL5ERYrTNX6PSHhlaeCVUd0zi1
         Ebe3HBcp4FU1uDVX2GHdLBYgDiPn9yQeO2AgIMSllt60lkGbexBOrYwaCpGNZ5B6uVY4
         aQiMRYxWobzgHuT9Ug2Uzw9nUo1Rj6vZP46/xybZeLIlFdKoHrrjYSZCSK5LWeeRdKJ5
         NPIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139259; x=1796744059;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PrUWjWWqqo3ALznTwpERUoyYzJI8hQFmZ4NiP+o/xPY=;
        b=YcKBNcEH/OAcBsLfwu2VrZjS+CbLUaXmC9h++s6p9F4Ib4atItdjdjh0hStSaJxNu+
         LoIMVex5y4SmuGpVi8MfwMsNLoTnEwCVGbe4ba0WZHah4eF2JzXTZsEpSHsRWwOUhkGm
         ZF8tKkTDCgWjovd+tsa4ns0f0nK9oPiFoWStiGQeHWz4BhVwW5DFtynSSoPFqqQpOeJj
         wqRu3BzWeD6eyS+EhQaVY+T0sj/7cCzOAuHvmfZ55UCn6Gvc77+F1PpqCM0rYxwjNBEF
         KUPg3qXrTxZYFbPcZqXgAFKqSIUBpRFOHzBCZNDee3fgvrsd2sh9BfluUv9XpuVnnVk6
         wjWQ==
X-Gm-Message-State: APuU4Z8VYxPZUd2/atq9tTrv1qlVl8ThBNpEcRovjNsi4UqHPcB/4hSe
	ovRCaaqiRGOLpuU+DcgL/02tyO9vwZbOtxgV3TgfOztMWmw1BRa2ZOt91iJziirf95Czm0QW/AH
	9CWyzhs+e2kd3cOCQZ6o1fhqDG1JGt5Nvh0aqs9sJGN/csY5oGGmDSzFEsYrONCaZUz5N2rC0Mh
	On/w==
X-Gm-Gg: AZFdTZcOkoC9lmCrfjVam3qhqMGNijQRgSlcBdPub9v++tcgxVQ7JfP9m7YxsxrIPX0
	Q3vLaqmEJr3NGhH+OD7xSEybil6/KQXSd0JkZKWxrrfjUtxfZqgXzhFMgEflcHoDYeN9YY+534E
	EU7sPgH64xaFx3u3Gvn6iNlCKRjnfVQ5TYZU2CDIM13M2y/HY5Ge0lVXkR0awriMk9CiHryD1Vm
	4QojQdS3jvCuDT511EzSxN8if1FAVsKVqARO04zZlQinu/5/XM5sWvfXvfXfloiQXS6aqzdXCy3
	8TlGqRnMSAPTY1MdgT+s5t+YSdXnRvTikTxAerhW+2Ihrkt+B2osHLVYgHehO6Yk+WVK6zES3bv
	n797NgzgdnH1Fdk9Fieg8m2bXox2bbVagerrM+bCiIEzUkHA2HxUKeUVra1TbRZHPVqkMU0+M2L
	m+CEEr
X-Received: by 2002:a05:693c:8642:20b0:386:9e22:ca4c with SMTP id 5a478bee46e88-3869e22cc7emr37740051eec.35.1796139258821;
        Tue, 01 Dec 2026 07:34:18 -0800 (PST)
X-Received: by 2002:a05:693c:8642:20b0:386:9e22:ca4c with SMTP id 5a478bee46e88-3869e22cc7emr37740003eec.35.1796139257989;
        Tue, 01 Dec 2026 07:34:17 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.34.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:34:17 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:51 +0530
Subject: [PATCH v5 21/21] arm64: dts: qcom: eliza: Add GEM_NOC interconnect
 for adreno SMMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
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
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1058;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=916HZkghFAP93rS+Z12/kp/2/Tf4T1g4q6fUmpx0J94=;
 b=BvmPZfGMQLawjI3b8xfo4+qAdPz6MuFanP0GZbDc2prxtF/TP/4i4tt/Gf/oDePMpWGAB6Xia
 2+1qXlOK4d8DcT+Tf7xQLqJMasJBswCKMWpirbOAScspxoo0+45ifYF
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: 4A42jGd6a_2Z94b1GvHlVAVeHi9FgNLQ
X-Proofpoint-GUID: 4A42jGd6a_2Z94b1GvHlVAVeHi9FgNLQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX7af8kfUO0EJq
 EM+wIg4KNnbj2+SWLpjFT06A2uYg2Iaxa8KHak8jujvHb+tA4UIZlNVrjNbTjpLsPyFxqTq5+cr
 dAiuFZky393UgG2zIZDzZKSWklbjvew=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXxVfx3IdSCdPD
 FVcHnFHgwPehSi4LkdrANkLFzOrIPlvz1SZMpEFqbFgEWIT+CB8fjpK5ZJrsC0yciXn3wY4nmaL
 VJZBg18v+Q6zI8SW227ZM1Z0lGo+rLMAkHrlBzX/4xgT5Zjtq6b3DqlTmXZ2rNScPh+XX/Xj4k7
 ciIXYK+lLQthSVLjnTdZv4TpDGxkfEh2FPqkKYwsdOnv34MxTfCxuCfPx8QWmRPizI6XE5oB3tQ
 bpTDusWoeENXN8qYQ+DebOgg3lvyA+pkqwi6NbG4lMdGH91S4/XEd6Cr3Zg13B/Pia2vpVii47t
 aBeMhRJPtU+uhrEYOVYvTcIPnlBnR7OIwSUWOs8tCr4ojFbf9pHEG+JdgVDfZDzORj4/Yc2ZvYH
 y4WJ6HFiCaTgwtdsUQt2m6gA0Zu2LePL5Jc1ln9WZPxCO0aetI2W/UKCQ2oMX+qjky9iGEdrWiv
 DHCT8m7H5AkE5pp7rNw==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ee8fb cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=kG0iW9uiJ9BVmnksB5QA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_153424_245251_A46A3FC5 
X-CRM114-Status: GOOD (  13.91  )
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

On Eliza the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 4a125ef386c0..026de638ddcf 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -3410,6 +3410,8 @@ adreno_smmu: iommu@3da0000 {
 			clock-names = "hlos";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		gpucc: clock-controller@3d90000 {

-- 
2.34.1


