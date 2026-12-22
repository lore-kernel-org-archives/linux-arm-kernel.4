Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A28606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 15:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Paiu1hrV;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M2EG5SyS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RA2RDQOe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KKs2rC87nUbXZqvMTcOTzoiPloqOBGZHsbIKdds3DH8=; b=Paiu1hrVAWrQ7P
	DulWpsHMM36i/OwB7oeiODyiZD0BEf9t2bOwgIvd4tTqaef04C82IYF1A50pUn/txRRPbdN5EFyOl
	el4ptgF+foJHRzq2BCxanGwvhTXx2P5MpXPb8Xm2XEzFvryIe6QcUAxeiZbLj6+lL4B3bwUgfNyzR
	M8DZC5Ptrd3b1NLkjIdMwKQuB4QHqK/ymX331GcIufgG048yyDJjlYeoL1bBW9edGXVkWJVowxcoc
	xAsWDaYcJ/SFWvRCObv5QtOs0l8WSiahEOsnU44Qv9y2fFWzO9b4vTpBlAprSkYcg7dmv+BOgXgju
	/zPhaJ/Dbq+O5AE7iRPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1dX-0000000AvV7-11Vn;
	Tue, 22 Dec 2026 15:18:47 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg1dL-0000000AvR6-2Izj
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 15:18:37 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELZcE4014740
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 15:18:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KKs2rC87nUbXZqvMTcOTzoiPloqOBGZHsbIKdds3DH8=; b=M2EG5SySul+/X4m1
	6m6fMzchgKBfSejTiKD4nuhMJLEaMEBTdthOnyZBKqmTxEjiJT7zne4G8Hh1TqAN
	ZmizodMltk56LS5rAHOsTDn323KWnjq9oCHDqwSTps82Dch1TmyQD2Pq3yWcDt9z
	mGPpQd+Df1sjP39MOe7QILX3id2JJXFTwAZD5cW9e9VQCfHxyPoZ4TD3qfBxeOkZ
	kPj0SynTL2FAHVocW5VwMDusbRZuFmsJfkykgB2mTlPyRMC7/HFLEmv4KEEUiYTp
	d/r8BPXpAAMalxGUnCiatukBOFCvAsDMCGSvbxRCl1rpTpEz/U69uoJAIQkoLVOk
	w54Rug==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww10tx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 15:18:34 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95452706a02so190464085a.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 07:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797952714; x=1798557514; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KKs2rC87nUbXZqvMTcOTzoiPloqOBGZHsbIKdds3DH8=;
        b=RA2RDQOecMPIMtCEwIQrGV69oVFgglkgP5cI3iQfdRyFaLwf14VOrt3kOiojY3U3vZ
         VjPkjBbuZqggqWUzhvSzSJ5UJ+DlbBBuatlGvA/IYycHF+VglOktfyY8jVN7/UUbBJR5
         LC7bgsVS7AZLRDII95IjriaLpPMjzO/E1Zpg3uwQDWKNES+szauAYVzzB3lRwSi4X1sm
         +w/9FQYnoHhIjapKcMhJBxorz2fWrSY3zGz1yP1HT9jsigVNfinPzGAn+F3xI3Qgy7NY
         d3amNZpdTL0lePndS1lEMPuQKoQyTkqe8ZUTpxAB+/XbiASWX6ihkuvDKR4EhfnRlZiZ
         zsmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952714; x=1798557514;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KKs2rC87nUbXZqvMTcOTzoiPloqOBGZHsbIKdds3DH8=;
        b=aaKRLioY8oMPHQcpmDI+9vqh0sGEvgauavpQXiftWgZOrN0twoFgV9ojiEO+ro2uwG
         azget/35TR3E0M+J/AO6R0Kw8O/Qw4jBopCXa7sXqON9T7YrEFYRtjK5IUJRrvq9Q6qa
         /cXnyQ4/C4e+WLRlSFuVKyxiTvwESfEXz03I92M714AtMpUt2/Zi03vUycOXHCSyoRrq
         OHA3CN/hP16oHuj4dwCLUy2JPiJK9/zhKoZBiMK5V6A1LDNfjDx8nbTaFmuBiQpt0ZDt
         xxred5lHUaqxMJmK9ndLC21OdSsDupFr5sbFckPM3kvfbLZDxFbB9OLMbnO8Mhkyxf5D
         MO6A==
X-Forwarded-Encrypted: i=1; AL+hErHH4DbzM8/cfgT9LlZ/u5SqEDdwUCSSdpCJSV49/x2ESlY06pXuaxxW6hyxd3buofVVU3hu+Agan8MdP7Hij4BW@lists.infradead.org
X-Gm-Message-State: AB4q+uEs9yh2QsKraXfpeRXVfMot6bq7NZ0r7Ql6L/X3dexO3VE87dlg
	3tsF9VxSKDyDZNPJiMK0RK68wkFg5TvwiXQ7Myt/x6UabHz9GlABzaGTVdZbXuSUYgB1z+1fh+H
	Okxqc20wormjErj/T+bmZzMuNkAKPV/jdTPCzvU4Tnc+Lz/xtjPyJjc5xVYT0GxxvC9JkO+ru+7
	U9Fec1Dvw7jQ==
X-Gm-Gg: AZFdTZdXvSxteUHIWXkQXPYLmm1Xp7vK+GhD6rqfdvKpAMvwcNsOWIez7vV1AyODcm8
	0gE8HlV4CsN/4q6FQStY+EWh/PvQO8eOc3N+eQgUVGumzdS2Ayfxamw0Tad6dzH7dfDxtTZqqfr
	WmRtac7aIwpeKxAICU0fRY2h/FZyB6gmqLybP7RjYNtjf0ImSEIzQ+KOP+MmMAGy71dcXnNnbwt
	egF0UPSjdYaMa2b9HeZmcPpMt3gSBrDJaeEbzwic6B62SYCJYsVs3tZruDWfTjrnEkoSTXnvdyT
	XvbTULk7FbR7j6brxaTR0J2A3AfFSqS4PuTVSNhGfRkNo7gV14Z9n6YW6yCRKCwOSQgQ23VO9W2
	e4OeTrEtxjGloFgRlwDKzduLMFTwaZz5VigBqcAHVVjS+Ua8zqgJEmbzZTx8TjUoyBdZCe5TdIb
	WaNFEYiA==
X-Received: by 2002:a05:620a:4142:b0:94a:7c04:631f with SMTP id af79cd13be357-9562c9bdd34mr420671485a.58.1797952713893;
        Tue, 22 Dec 2026 07:18:33 -0800 (PST)
X-Received: by 2002:a05:620a:4142:b0:94a:7c04:631f with SMTP id af79cd13be357-9562c9bdd34mr420662685a.58.1797952713280;
        Tue, 22 Dec 2026 07:18:33 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:69a0:6ab2:3809:175f])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca76bsm251803366b.19.2026.12.22.07.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:18:25 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:18:14 +0100
Subject: [PATCH v2 2/5] clk: samsung: exynos7870: Do not define number of
 clocks in bindings
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-clk-samsung-nr-clks-v2-2-331151a43e79@oss.qualcomm.com>
References: <20261222-clk-samsung-nr-clks-v2-0-331151a43e79@oss.qualcomm.com>
In-Reply-To: <20261222-clk-samsung-nr-clks-v2-0-331151a43e79@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
        Sam Protsenko <joe.skb7@gmail.com>
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3628;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=8sppKWlaTvUpT/0eW+LMK70kvaG4ZvlduTVAktGU810=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKpS9uqC2u/r2XCwB/AgZH2g5NWhITQ6LvrUwT
 gZGW3UEUXSJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayqUvQAKCRDBN2bmhouD
 14d4D/9uoS9ftsZxda0PvyM8sPbnP8nTMezcVZwj/p/6Y56NgegTEb8YQKomgOT47lM0UEJIrjp
 ZcsQ+yndMnCGgW7C9ztnyuff8wk2gNR0knzbG7ETutuGOxNHCpLPcRI6ugUJirD0bP4qy9KFWvx
 MxCqPYQzrwi4AnJBMovi9/vgcKxTAX9lR1byeg7vFcKYJFFD/I8DGNXIG9QIczX5HtUMnwiDZ0s
 VFKnHIRnLOg8b4zZsFoy/3xhqrqbxt12jbWJgaj+zxVvnakynUyUXIK1mKOXJTPrjAmPyfYR6dC
 SuSCsPaoxQe7+FvXDdBSi2mBiF7hDT3Y7yObhNG+lgnOpeHCEGr2x+EGyBKan3xfYWUZQu/0w1P
 rgI2OrD9C7IIjCuu/sasdXHmlZMy2BkTOV3F6rx52OPHybM9+wrKCf63aGaVatrqQARPL5oGsXV
 kzNFyaVcv0kxxZqFq9kom9R8VCKbkcuZ26ECIUqkYUeMIhlqf3R5p9cmHqz5O/AY6J+P+9jUu8L
 BhXv9eA6Ogus2wgqFOALQ8XEJ/sNAjRVX7o+ZOK2gUAsTK9TlghWaKN6ny3CD+SiBGtuiZL/vlQ
 omerzC6y/fTopkcBT25aJE2K632ihGXMR1v6GvQA870kyWKsJo7uQWtXNLai/w+56zeCCFzUZ7q
 8Zn1u831XpjpRkg==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2a94ca cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=hD80L64hAAAA:8
 a=EUspDBNiAAAA:8 a=_JpO2rBICvOlndRWXC0A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: Veb_RTt0tn-QNGVUaPO1ircG6GYgRqqc
X-Proofpoint-ORIG-GUID: Veb_RTt0tn-QNGVUaPO1ircG6GYgRqqc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfXxkBdcx1LqNDt
 /4hDrGeITo94ZSdtIzYlWQyfXx9LNT8mu0aBzrZIIf7i0L9AI5OtCX9eatGCSGZRuHd8FykpYw3
 6BYfN9kMeDkKXx+BkwowyLl0tKdYthw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX2M6jhp1fsata
 OPtYO/xHNywP0+hFGqqsl36NL9jWjyd3OTF1ixZ/VVEJI4vXRg++jDpAhjZBH7dHKnpgOOkBt6T
 j4+5Ov6M5oIbQSNxpLa9JVeh0B6VQorfmZVMsIYDPBbJXEFqJ6EpDU1PEl/wBPmg42hJhxWqLCm
 3/Z7HUDpA0FjHXIhasyliCtvdENIJkcI1PtKcCAW8cXtXRraVSIofaDOtEfWcfU+DOCvhz89cp7
 F5qn3cAKnApaSc6a2TT08uuZ7q0BFVl+YaSI/aEDrAbf8uR5cLcXXgF2YG8VkDkgFpoAu7kv5/x
 kISGCcd3ZJnCkCBZpfaoS7IWD6/XX1zB/gpqorDDtrpTOvpYY9rWLAV7xJzAO3Glvle2YF6lyli
 u7+4ay+wHHJOUDCePqY4w33+srSXhd11zXXEJM7zv74VKFRjstqZqavQZVRf/yJhoBtPMRYbwLa
 RcrdqDN/1sv9a21D8Qg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220044
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_071835_893509_6693DC0D 
X-CRM114-Status: GOOD (  17.10  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNWANTED_LANGUAGE_BODY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Number of clocks supported by Linux drivers might vary - sometimes we
add new clocks, not exposed previously.  Therefore these numbers of
clocks should not be in the bindings, as that prevents changing them.

Define number of clocks per each clock controller inside the driver
directly.

Reviewed-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 drivers/clk/samsung/clk-exynos7870.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/drivers/clk/samsung/clk-exynos7870.c b/drivers/clk/samsung/clk-exynos7870.c
index fd39ec77804a..e9e979bca557 100644
--- a/drivers/clk/samsung/clk-exynos7870.c
+++ b/drivers/clk/samsung/clk-exynos7870.c
@@ -150,6 +150,15 @@
 #define CLK_CON_GAT_MIF_CMU_ISP_SENSOR1			0x08c8
 #define CLK_CON_GAT_MIF_CMU_ISP_SENSOR2			0x08cc
 
+/* NOTE: Must be equal to the last clock ID increased by one */
+#define CLKS_NR_MIF			(CLK_MOUT_MIF_CMU_PERI_UART2 + 1)
+#define CLKS_NR_DISPAUD			(CLK_MOUT_DISPAUD_MI2S + 1)
+#define CLKS_NR_FSYS			(CLK_GOUT_FSYS_USB20DRD_HSDRD_REF_CLK + 1)
+#define CLKS_NR_G3D			(CLK_MOUT_G3D_SWITCH_USER + 1)
+#define CLKS_NR_ISP			(CLK_MOUT_ISP_VRA_USER + 1)
+#define CLKS_NR_MFCMSCL			(CLK_MOUT_MFCMSCL_MSCL_USER + 1)
+#define CLKS_NR_PERI			(CLK_GOUT_PERI_WDT_CPUCL1_PCLK + 1)
+
 static const unsigned long mif_clk_regs[] __initconst = {
 	PLL_LOCKTIME_MIF_MEM_PLL,
 	PLL_LOCKTIME_MIF_MEDIA_PLL,
@@ -731,7 +740,7 @@ static const struct samsung_cmu_info mif_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(mif_gate_clks),
 	.clk_regs		= mif_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(mif_clk_regs),
-	.nr_clk_ids		= MIF_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_MIF,
 };
 
 /*
@@ -1009,7 +1018,7 @@ static const struct samsung_cmu_info dispaud_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(dispaud_gate_clks),
 	.clk_regs		= dispaud_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(dispaud_clk_regs),
-	.nr_clk_ids		= DISPAUD_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_DISPAUD,
 };
 
 /*
@@ -1130,7 +1139,7 @@ static const struct samsung_cmu_info fsys_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(fsys_gate_clks),
 	.clk_regs		= fsys_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(fsys_clk_regs),
-	.nr_clk_ids		= FSYS_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_FSYS,
 };
 
 /*
@@ -1246,7 +1255,7 @@ static const struct samsung_cmu_info g3d_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(g3d_gate_clks),
 	.clk_regs		= g3d_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(g3d_clk_regs),
-	.nr_clk_ids		= G3D_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_G3D,
 };
 
 /*
@@ -1433,7 +1442,7 @@ static const struct samsung_cmu_info isp_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(isp_gate_clks),
 	.clk_regs		= isp_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(isp_clk_regs),
-	.nr_clk_ids		= ISP_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_ISP,
 };
 
 /*
@@ -1522,7 +1531,7 @@ static const struct samsung_cmu_info mfcmscl_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(mfcmscl_gate_clks),
 	.clk_regs		= mfcmscl_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(mfcmscl_clk_regs),
-	.nr_clk_ids		= MFCMSCL_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_MFCMSCL,
 };
 
 /*
@@ -1772,7 +1781,7 @@ static const struct samsung_cmu_info peri_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(peri_gate_clks),
 	.clk_regs		= peri_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(peri_clk_regs),
-	.nr_clk_ids		= PERI_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_PERI,
 };
 
 static int __init exynos7870_cmu_probe(struct platform_device *pdev)

-- 
2.53.0


