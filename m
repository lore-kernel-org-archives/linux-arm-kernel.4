Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37086606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iRDNuTQ7;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gZOnhqAl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FD8dmeIQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sSG1XF9MEDWOQVkfrmvMd+AhvAd7CvF+2af4GaLh+Fk=; b=iRDNuTQ7UjeDc1
	FK1O6I58Gp7qBi2JsjGay91z5V91kAu3EpfPvYvg/Z6N3tlaSoqcSc/LFkVVxwQI4B82Y5rEMdo8Z
	mqkxUOpRH5aTNLEZ8KnnPxDTDYRUFdRpy1ed95mzgkxdndlP3kIa4cnN5/vsAG5u3ukMbUAYGknKQ
	miNMPYjOU3LbyDJM4Z2Yvy3Qn+LfFapTuQhJTC+Q6a0hFfVwplPM9MiiL7Sy2HdK1O2O8h3hZUkeg
	zkMe2JbC+M9JU1geYu117RsheGeIuTs/R8bcKVkCrORkxQQsuYIJp1+tZvE2BfZ9+Zi1c2NAXCz1L
	0UWI75yMiDVv4bYIxRmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7WD-00000007wlY-3rTu;
	Mon, 14 Dec 2026 14:59:13 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7W8-00000007wiw-3IrB
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:59:12 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjrWi1411822
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:59:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sSG1XF9MEDWOQVkfrmvMd+AhvAd7CvF+2af4GaLh+Fk=; b=gZOnhqAlIzDyqO3i
	qmN1gOXcj+gCUhPnujifealJCuzcRiS6WlCd+ILiqJBz/KgJ5oMI+3ywslpLpst8
	8b2RTgtwKWKaVR0y79Snp3OGrFOUdlXK8joHywEeLZz1SHIXoBYwyP8+c8Rs5zJy
	IpO9qwo4CL9ldSLssOHGC4RoGl2hvxNitrga47zyTBlFtDHS3FLRSvPq/h6/fQkj
	9jwtWm93Yl+RZkrerUmkHoaoGmF5jJRWYubudPNZRumYxzRFdaupoJg+K1YVhOk8
	HhM796fNEvzmkMmQkaWeokX0g8EJ5kiMMLuofaln0o1GAUUGduLDUtL1XGaL151h
	fLdPYA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8grt5n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 14:59:08 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b890462b83so3683598a91.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 06:59:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260347; x=1797865147; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sSG1XF9MEDWOQVkfrmvMd+AhvAd7CvF+2af4GaLh+Fk=;
        b=FD8dmeIQ8Zmmdpe43J/Yfwv2KMdIGa4sNBqGt+1cj4ETFaozjBhWPfMQ01fnCUO0mV
         AxNvMW0guQ5KbTXiihtC67XTKCrf+6wZ4uYn8IB2J3D/trENt3R+ocrCofqTR0gFmFfa
         gCkqm1+kiQMddecYV5u8cGtFFn7XcaPUpF8Af9gJde3KVoFDw33rFdNsHwW7/ELP7sHt
         qH6uEtj/+wHM1gpmFjspiDChJH2yBaE4ngGfIxcsmpIjmvthLEY1T/Vlct7hF95F+3Xy
         GLDEiwg7X32wRhWIUAvKr/N1JcnIg+DblQkH/qNsGjrTREH6jztl4hXkDLPeVjl4dwF9
         L8PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260347; x=1797865147;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sSG1XF9MEDWOQVkfrmvMd+AhvAd7CvF+2af4GaLh+Fk=;
        b=FqpoMFvdv1jfA1baVneyxKzq1eSjBjZ8iMUhvSbHiEOb5WIDlG0LlXWTFCNujzyOTr
         vTNlnOZoTMlzZ2XMuthT+qZC6cAgNOyecfqLeB9Hxik2h7SNW3UGWndojaGYlOA8EqEv
         F4+nbJat9HcOwtiv/POKcUWSRWnm7VRb0/qLglMAeoJMpdlpybTxkRtxVxljzIoaRz+A
         aEvThDjJWY2bHfqWwSRs1xK+uOgg0wO59tfBRhylyoJtkwcX5SGUt44Uqk92IO4yE3sB
         63szTDQiIJwCCq7V6zUNa7K8l4DkByBSp5cyIcGdKpsrSyJXegzcVFAT7uVd+oAngMcS
         h2QQ==
X-Forwarded-Encrypted: i=1; AL+hErE6misjlHXBPxg+nX69Z+7w/SpdUZT30aSXcLIAxC4HrNMhbikAZ+zs2QZ9ORd5W0sqZAuZym1uQUPT3cDXahB3@lists.infradead.org
X-Gm-Message-State: AB4q+uGHrmBymWG/J8Edemuq8eM4NtCll9WDXHkDvFA1l6hLBR80h+GO
	iLDga8oU0P1lg2eYyIApOI4rIWzGni/krDSLr/IEwU2dCWu+NqXE03ZsPGO0Lr86CtaBiM5hEVU
	zbNmObfOGLTYNxhCClzCAM+Jkvrqk365qHYqNbGb8UXflsm64A+teLw7k6+3oW26waSs2FDor0k
	oUow==
X-Gm-Gg: AZFdTZdP3VUDeyJgvSgYesQLF+OLVAsPggNpyW+VO4oshgnpMUWLeKCCLVRMOBu0BHm
	2UhqJXczZ0JpxxRr3zPm92zm89xDue5KKZWUFjUiDH7AO+Cba6eUWZ9n8vml9qf5fnP3gyjFwq0
	a4Re5HkrJGU3DyjFjFDpDVtZD/mc9kSd4zzQM6ILJG2pTVex37O4CBXe0Ehw3skj/HQkOwFHCzV
	CTFpU1Jo/ELVzO00IbCPl4m8COKGtmzexZwWwfimZVNO0IhL74x17wjr3xBe+R/4c2IhLNr2Xaz
	qDWsgh4ZoMDOzxcrGh4ih00A4DA2N3nch2ECfbtSS08NOpioNJr1oku6Fw/EhtyJdMGOaTdd10Z
	PmhXQkqc8SOk7Gb8OmFoov52+Gct4h3tTo5hPLaD7UOSWG9vPFy7niMJEcDpGBba8mz+sdfuwCk
	u0ie72l/dSfBN6eZqz3VQYi8NnWVipmpjU
X-Received: by 2002:a17:90b:5404:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b8e9fe1615mr4480809a91.19.1797260347250;
        Mon, 14 Dec 2026 06:59:07 -0800 (PST)
X-Received: by 2002:a17:90b:5404:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b8e9fe1615mr4480750a91.19.1797260346641;
        Mon, 14 Dec 2026 06:59:06 -0800 (PST)
Received: from yli42-gv.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b6221dasm265609a91.14.2026.12.14.06.58.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:59:06 -0800 (PST)
From: Yin Li <yin.li@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:55:34 +0800
Subject: [PATCH v6 6/6] arm64: dts: qcom: nord: Add MPAM MSC nodes for the
 L2 caches
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-mpam-resctrl-dt-knp-support-v6-6-d66399ede171@oss.qualcomm.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
In-Reply-To: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
To: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Yin Li <yin.li@oss.qualcomm.com>, Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797260237; l=3174;
 i=yin.li@oss.qualcomm.com; s=20260811; h=from:subject:message-id;
 bh=nh6GyddSlATafxq4IRZM1X2fNmNER204oAx4kxmBwhw=;
 b=2s0aNqfIYIBR6NlrRSrcoboTSVfHUDJoG1ARoD07FK8I6epBxGRpo7xXoZEKmOPGB290C1J7i
 9+KhyuweLJsDYcrSf3wPB7wUruDZqIcVxyBDrf1Z9YRJj7pM4Q6/Iao
X-Developer-Key: i=yin.li@oss.qualcomm.com; a=ed25519;
 pk=e/2LM97aSWGBMrxY240URBi9Zi8/kL5hXgB+VHkYvW0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXyGJNTGeKTD5E
 3wlxjhfwBJl7vJ19ltl7+qoLTWwgntgKczr/6sAgzAIg387x0abCxPioo5bxB81hDgjKjLp1EYH
 Fmk3mvIjmNubLanKaieQNmHczyYK73XiJRD2DuYvqXdQARSEp/d253sg1Y5kKLtCsIy6chZz5m3
 lTTRNrK1tz+CfVYGtP/KodcM8pssxGWzy6oTI9BSSLLZ1or/+e1Obk/VwXhitroEmoWE69kk0gD
 mEZuvIH07mBd4kshAYCzmPUn3OXAq0UMyfEK11WJULtbNHKPY5uohMGpLNiycKT301cqAubycGy
 0UKqhutFzXMX2uCTu2El2bDCWZaWNZlAkjc+5CKVDgbEGvW2iy2E3mm8AxjUiX+5PXYL+5fVv8z
 PmbfDQIih7W5H8G1a3fRf/xp50k68Psd+hkGKjDNYBIFCFNZiNBmh7BZQDdmkApdR+QmoH5yO+2
 YE/+RjiCku1cLxDzOCQ==
X-Proofpoint-GUID: srGC6KMe5f-KJkGl7liYI5WTkfyr-gkW
X-Proofpoint-ORIG-GUID: srGC6KMe5f-KJkGl7liYI5WTkfyr-gkW
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b20043c cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=SOWVPGG40zWAznzFnVgA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX67Cq/63Fb4uF
 Itb1kH4X/gZAjhNoKnnZko28bThH1q433zTisqIPdYbzhzXSimG5Hx9Y8X6YVgo6ZVQEJZAp89/
 5IXURVSA7e0BBWF/f6EEtm0CTPSdCUk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_065908_855826_8EE2359C 
X-CRM114-Status: GOOD (  14.80  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add an MPAM MSC device node for each L2 cache. Each MSC is nested
directly under its L2 cache node so that the cache node is the MSC's
parent device and its CPU affinity is derived from that cache.

The L2 cache nodes are placed directly under the root node rather than
under their CPU nodes, to allow the MSC register region to be mapped:
CPU nodes do not provide an MMIO address space, so an MSC nested under
a CPU-parented cache node cannot be mapped.

Co-developed-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord.dtsi | 72 ++++++++++++++++++++++++++++----------
 1 file changed, 54 insertions(+), 18 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ed6ef7bdc496..c57edbec4932 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -29,12 +29,6 @@ cpu0: cpu@0 {
 			power-domain-names = "psci", "perf";
 			next-level-cache = <&l2_0>;
 			#cooling-cells = <2>;
-
-			l2_0: l2-cache {
-				compatible = "cache";
-				cache-level = <2>;
-				cache-unified;
-			};
 		};
 
 		cpu1: cpu@100 {
@@ -101,12 +95,6 @@ cpu6: cpu@10000 {
 			enable-method = "psci";
 			next-level-cache = <&l2_10000>;
 			#cooling-cells = <2>;
-
-			l2_10000: l2-cache {
-				compatible = "cache";
-				cache-level = <2>;
-				cache-unified;
-			};
 		};
 
 		cpu7: cpu@10100 {
@@ -173,12 +161,6 @@ cpu12: cpu@20000 {
 			power-domain-names = "psci", "perf";
 			next-level-cache = <&l2_20000>;
 			#cooling-cells = <2>;
-
-			l2_20000: l2-cache {
-				compatible = "cache";
-				cache-level = <2>;
-				cache-unified;
-			};
 		};
 
 		cpu13: cpu@20100 {
@@ -348,6 +330,60 @@ domain_ss3: domain-sleep-0 {
 		};
 	};
 
+	l2_0: cache@19870000 {
+		compatible = "qcom,nord-l2-cache", "cache";
+		reg = <0x0 0x19870000 0x0 0x2000>;
+		ranges = <0x0 0x0 0x19870000 0x2000>;
+		cache-level = <2>;
+		cache-unified;
+		cache-size = <0xc00000>;
+
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		msc@0 {
+			compatible = "arm,mpam-msc";
+			reg = <0x0 0x2000>;
+			arm,not-ready-us = <1>;
+		};
+	};
+
+	l2_10000: cache@1a870000 {
+		compatible = "qcom,nord-l2-cache", "cache";
+		reg = <0x0 0x1a870000 0x0 0x2000>;
+		ranges = <0x0 0x0 0x1a870000 0x2000>;
+		cache-level = <2>;
+		cache-unified;
+		cache-size = <0xc00000>;
+
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		msc@0 {
+			compatible = "arm,mpam-msc";
+			reg = <0x0 0x2000>;
+			arm,not-ready-us = <1>;
+		};
+	};
+
+	l2_20000: cache@1b870000 {
+		compatible = "qcom,nord-l2-cache", "cache";
+		reg = <0x0 0x1b870000 0x0 0x2000>;
+		ranges = <0x0 0x0 0x1b870000 0x2000>;
+		cache-level = <2>;
+		cache-unified;
+		cache-size = <0xc00000>;
+
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		msc@0 {
+			compatible = "arm,mpam-msc";
+			reg = <0x0 0x2000>;
+			arm,not-ready-us = <1>;
+		};
+	};
+
 	firmware: firmware {
 		scm {
 			compatible = "qcom,scm-nord",

-- 
2.34.1


