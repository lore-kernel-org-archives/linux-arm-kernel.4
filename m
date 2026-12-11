Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7217606A685
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WOCE9r3n;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DjTiai7i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i5FqZNqZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8M8FGdzgn8jGMQ3quk4qMXsfUoyMTo2prAhre2ZKIhA=; b=WOCE9r3nw8hTzV
	rD6bp5LYVnh4ycQHLt9nxj4Qmo8LsKGh0L2wwIefP6qNsLSE47YnEco7qVzVe4ToRU41QREBuZGm4
	GbUrkmqb4jHpau5NnQ9b9/Fy+V/MixHnSga48/4hXhGgr4Ux3F5MuGbLHCxktgZUKnmmABsWC/QJ+
	PsMIccbLMyMjox6/dQzfYALhGaEfnQ6duBR5MRnS8OoCKpycC4bM8Bx9I617j/oEdc6pO3e4RSt/b
	9FP7WW2iMeipUvwpsvk1t6ygB/vGlqGculkLjNu60OXnm99aNw+5aGbyQbyP1p2OLx2OD47ZSEKzF
	vj74Zp2IrrfhFKqr8vbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4fr-00000001W01-3FGg;
	Fri, 11 Dec 2026 17:44:51 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4fo-00000001Vy3-3dWw
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:44:49 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGu8ej3463050
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 17:44:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8M8FGdzgn8jGMQ3quk4qMXsfUoyMTo2prAhre2ZKIhA=; b=DjTiai7iUGX4414X
	K4Sp98/Q2OBrgrdNPHjVorrlnnjVs/3aq4gcb3jDdyGPxTlIHhABn/gvJWO9eSu+
	1HEz+SIsYjVCYZF7gSPlROCEgNKso1SfMZNItqKxEQNdpDWvdZOIHJgLPS8ipass
	yxx4URXe/qkGo0ZsZD6qWV4KbCHUcRyFhjau6aphTkWqSQfqC1Hl0yEguJSPFa5G
	8Kq0xD8DCVI9Nv6qWqQARPlgJ6sxUnE9UjG7g2K9Ms6424Qng7H53baqlkzbOmzP
	Ke5QkoUgMVYEK2dcaJ5D1qfhuJtPQl9gNwZPvZNChXZiIHyKuL3OmkK1rvuOQxUS
	UE6TcA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbbntq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 17:44:48 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e3cce972adso1239818b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 09:44:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011087; x=1797615887; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8M8FGdzgn8jGMQ3quk4qMXsfUoyMTo2prAhre2ZKIhA=;
        b=i5FqZNqZLE5Q6Ei6cH+4oNODD75ODC+zj0nqm9SgW5E0wVgqFRVjcVpn5gNicOG/KR
         gnkCuon/jjEF6A7o9OKOft5zm6FpGqq3kQxDKFstT6vh1Y3hUM7YE11bwbfhE9eT3JYT
         RyvA68vqufnaO5tAoketWnaoVafarsyyKBTfO6IgkJa0e2HfIAWHB4pd/FGD5S+Bid9f
         9s11PAJzLri3r/93VBmgiP0YocDHFHa4ABHwvkHTPdTAQIKvcdymhGPWubeUUpsAxZvi
         GOp1IP/lriPhFMOreF0FyRlFqBU1H1eEDum6iTwT21GGtO50GtzqPfUWZUZ0MUDYuynn
         jHgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011087; x=1797615887;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8M8FGdzgn8jGMQ3quk4qMXsfUoyMTo2prAhre2ZKIhA=;
        b=P3VEcWt3Cca9xF2Mhc5tEGNa444lbTBXWIL0oH7fW7CyIG+VST9bjrmAr6ml+Lc1cc
         eLglAgJNKFQBnq+bl6t10peDbjX53OBIBduXrzxTdG6MMd4DabCcEHZkSjRi+5gnJpRh
         ms/L79TNHegiK+o8xRgdm+uaveTziey/ONTsbaQ5RarUPmrvmSMX7fqmWQICd/m+ncA7
         a0JI56HliI3VlcAEhjvyPBAu2+RydSKAlHrVXYqQILlDYKFFBzzjcJt25Fajc70+Edj1
         mKY7CqmUHbZsTBhuglob27u7Qk/cNOfEeTU5FAL0pGcrpLBH5JhbsCbPfdZqdx8wSK53
         FVQQ==
X-Forwarded-Encrypted: i=1; AL+hErF81j60Ud/XziGmIq0qwQtnpeHDRWlekLjCPfubwKdkcQkMyrehMFRjnoUEQeKcC6/47rIu7ByV1BSprJfXt0fP@lists.infradead.org
X-Gm-Message-State: AB4q+uEygn1H8OuuDfYxe4Cra7aKSQ44FI3wf0/jPDDIYr0bESGJB8jp
	NmTXaqwrTTK2ihwqEas4ALbu3qHOYQ/QAKfKYFz2q9/0F5Bk//UWX8DLNCuzScXdJBVnTk4pNVU
	8NJVRhYkpDBoAaO+zgUTvl/hAwnIgBY8MI0+SR7sfFrzbWMIRuIqKzztujoGx38qKy7+ppHoUv0
	kYGA==
X-Gm-Gg: AZFdTZdWyf1dwmP+svXwm8gZjsi7Bo9GXdAO9/xgYtWBmFtWELRIf1el9dlbUsiUmRw
	mGnnDlZQg98gEVy6/SSxFlUf0nc6VsAx3xKnxPxgAynrn0aWTlvYTuRnyPwHcTPQ0VE5HRRJ+G0
	ZMFP9VSpREJsY3P2oVP7vWSWr7yjw6AXSlPMl5TWRknaSuSBVrdXxMP8+7D+4GRwhBeUHQ43tCv
	gk7pQJEJnPRGsBr9y7QTxsoOu/BjNIuycl5GTdJNnBWnzRFyA59mim/JFPO8rJkYy+IGSd+y5xk
	hs8iGdXOfjht5h6kPreJSS16r8a4J9Q3gXdUbJTeId8uq8jZEaqmOkfvqaCfphBEcBEz3inQemk
	7FXXOOzlZ+y3ojq6mOkC2/ZjapcJHbwIP3lx3z/lKuEvmZTlsFAXv0nM7rUb+jeZeFhuZIzvNMn
	8pD7NBdy0=
X-Received: by 2002:a05:6a00:9094:b0:8e1:bab1:bb7 with SMTP id d2e1a72fcca58-8e7c94302a8mr3174080b3a.46.1797011087310;
        Fri, 11 Dec 2026 09:44:47 -0800 (PST)
X-Received: by 2002:a05:6a00:9094:b0:8e1:bab1:bb7 with SMTP id d2e1a72fcca58-8e7c94302a8mr3174039b3a.46.1797011086682;
        Fri, 11 Dec 2026 09:44:46 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.44.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:44:46 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 23:14:29 +0530
Subject: [PATCH v4 1/8] soc: qcom: geni-se: Populate clk_perf_tbl with SE
 source clock frequencies from perf OPP table
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-1-7b44d4c13aec@oss.qualcomm.com>
References: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
In-Reply-To: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
To: konrad.dybcio@oss.qualcomm.com, Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>,
        Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Mark Brown <broonie@kernel.org>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, chandana.chiluveru@oss.qualcomm.com,
        arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-serial@vger.kernel.org,
        linux-spi@vger.kernel.org, linux-i2c@vger.kernel.org,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=3405;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=vuUn4yWEa7e1eRXufXiELEjcwBdJodi5IkVqwMOx9VA=;
 b=kPrFDgEbA0w7ixpLU8pneBbiksgJ9nSDYkTL085XEGyZiVkRQ21pS0+rrfeXCEdwdhFQVmJdO
 bsEbZU7fkPxCnVMH40YcHmtmSmLF/1+DCbaWYjMz1ofR9yKcchRAZfy
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX5x1BGJ6Ox5+1
 RSFNFcOVlyACDh3pAqYET01NOFslt1XqyD1jMVSmM4yBbGvh+57HIG+cjlPBB/HD+7g1daZ8Xw4
 E3hzIuWbmjKwjOmAIj9I5grVz4GK6w0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX4KaI6S+jHYCj
 VhSGRd85UrVJAeoyq3tMT3GZrywpkMwTBiYsuEhRf8EU9rzJMBUoxscRsDWHK9hA/Rh8UdP43UC
 SGPtX5lCgYR8uKRbVFCktQEtXxbxPWjVnujRqTo0aGibnvzSaVKsLSG/D/TOLZH0JubUdVlLkAH
 zv92tbkrbqAB+RXdyhzHg+bUcdkB8qUs+4WtuZ7VLWoRfGrStW22+8jOljNmJIsuSljjpv1xB1B
 1/GDCWtPPPr3MsOSMKJ3FaV88XQqynpABPKJJe48XMKXMlVyjgDyJRtEkTs5zLom4ez0fttf/Yz
 wrlSlO5qGrYmfMAkDQEj8uvODtKWjyRUpaxWdLG6ioNeEPceYAIDGnrP/erSP+XI+4aT2DzocoD
 gk3RG1a0OGFsMJeQCL838JyN9dJH5o7rVWtRsT6pKJv4lxfpMoJ5U44dNpOcc9iatI7QDYj/N8m
 5ZxXg6KX8acnYiP7t6w==
X-Proofpoint-ORIG-GUID: ochwZdIl9XyCT-7N8xKO6IpP1oqcHidM
X-Proofpoint-GUID: ochwZdIl9XyCT-7N8xKO6IpP1oqcHidM
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1c3690 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=CVJBOM8IPza3kUTEG1YA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_094448_933365_840B915F 
X-CRM114-Status: GOOD (  21.36  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently, on the SA8255P platform, protocol drivers attached via
geni_se_domain_attach() treat each OPP on the perf domain as directly
corresponding to a protocol value such as a baudrate or requested
frequency, and simply request that OPP via
geni_se_set_perf_level()/geni_se_set_perf_opp(). This does not allow
computing a source clock and divider combination for a protocol
requested frequency, unlike the Linux clock managed path which derives
this from se->clk_perf_tbl via geni_se_clk_freq_match(), and then
applies the matched source clock frequency with dev_pm_opp_set_rate().

Change this by treating the OPP table exposed on the perf domain
device as representing the actual SE HW supported source clock
frequencies, the same role clk_perf_tbl plays for the Linux clock
managed path. Populate se->clk_perf_tbl and se->num_clk_levels by
iterating over this OPP table in geni_se_domain_attach(), so that
protocol drivers on the firmware managed (SA8255P) path can also use
geni_se_clk_freq_match() to pick the closest supported source clock
frequency and calculate the required divider, and apply it with
dev_pm_opp_set_rate() the same way as it is done for the Linux clock
managed path, instead of relying on a direct frequency/baudrate-to-
perf-level mapping.

Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/soc/qcom/qcom-geni-se.c | 34 +++++++++++++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/qcom-geni-se.c b/drivers/soc/qcom/qcom-geni-se.c
index 6a7bb9807f50..06d4e8e56ecb 100644
--- a/drivers/soc/qcom/qcom-geni-se.c
+++ b/drivers/soc/qcom/qcom-geni-se.c
@@ -1172,7 +1172,8 @@ EXPORT_SYMBOL_GPL(geni_se_set_perf_opp);
  *
  * This function attaches the power domains ("power" and "perf") required
  * in the SCMI auto-VM environment to the GENI Serial Engine device. It
- * initializes se->pd_list with the attached domains.
+ * initializes se->pd_list with the attached domains, and populates
+ * se->clk_perf_tbl from the OPP table of the "perf" domain device.
  *
  * Return: 0 on success, or a negative error code on failure.
  */
@@ -1183,7 +1184,12 @@ int geni_se_domain_attach(struct geni_se *se)
 		.pd_names = (const char*[]) { "power", "perf" },
 		.num_pd_names = 2,
 	};
+	struct device *perf_dev;
+	struct dev_pm_opp *opp;
+	unsigned int level;
+	int num_opps;
 	int ret;
+	int i;
 
 	ret = devm_pm_domain_attach_list(se->dev,
 					 &pd_data, &se->pd_list);
@@ -1192,6 +1198,32 @@ int geni_se_domain_attach(struct geni_se *se)
 	else if (ret < 0)
 		return ret;
 
+	perf_dev = se->pd_list->pd_devs[DOMAIN_IDX_PERF];
+
+	num_opps = dev_pm_opp_get_opp_count(perf_dev);
+	if (num_opps < 0)
+		return num_opps;
+	if (num_opps == 0)
+		return -ENODEV;
+
+	se->clk_perf_tbl = devm_kcalloc(se->dev, num_opps,
+					sizeof(*se->clk_perf_tbl),
+					GFP_KERNEL);
+	if (!se->clk_perf_tbl)
+		return -ENOMEM;
+
+	level = 0;
+	for (i = 0; i < num_opps; i++) {
+		opp = dev_pm_opp_find_level_ceil(perf_dev, &level);
+		if (IS_ERR(opp))
+			return PTR_ERR(opp);
+
+		se->clk_perf_tbl[i] = level;
+		dev_pm_opp_put(opp);
+		level++;
+	}
+	se->num_clk_levels = num_opps;
+
 	return 0;
 }
 EXPORT_SYMBOL_GPL(geni_se_domain_attach);

-- 
2.34.1


