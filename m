Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB2FB606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 13:19:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TyMypRV7;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fyswO3n9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RvbDFlc0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kyY+eElvm32QA8bBHsBYi3c/ViAqnkBzco8IBzrwOHg=; b=TyMypRV71DQzOrI+0O/ZVJqgqI
	bSgpAlSBthvYRYPh12uS5hM1jU4gHpYNUTOYvyL1ARdK6syCk3RFhnqhZ6wXW4Vri7tfnBKVatb3j
	M4EusOBXOkTPmA4Hg/tiqGmwF/K6tvCeDwdHIoe3Vnrsyb+cVbPT1BtQf7l8EUaTKEDTzP1WI68KY
	ld868SnM1qDhtb3E1Se64oW4BK20WBWKlOA7HoWW8Z5Zi9r0LdXQFGN4FNqR2bO2SlHvP1BlR3Y1q
	SVB300oWSUDPd7X2NkiGuIHYo53f1f6IiyUAMvcjLQEeF51JZhYsmatXNIrcfkfROSXi0GkJKdIxa
	afWncJfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xav5o-0000000940l-36Eh;
	Tue, 08 Dec 2026 13:18:53 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xav5k-0000000940N-2Kw5
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 13:18:50 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DAv1A795825
	for <linux-arm-kernel@lists.infradead.org>; Tue, 8 Dec 2026 13:18:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=kyY+eElvm32QA8bBHsBYi3c/ViAqnkBzco8
	IBzrwOHg=; b=fyswO3n9Y7D7GoG8bUby/6KDpYeMhHmJ7jzX5jYvvPN6TxdB2Mz
	0UeRLaq45clz97qaCTVFf3YeDPCNdEGuP28nIVjn2czhn1uMvT9c2soF9g5fyW7X
	XcNchtfM2WtjBGdnxFZ9XieklcKkGYmuPKY8dFFaIKJPT8cJaslJ1aigtRMZwPlZ
	YGtAweB7QdUmatsLr2XuQ5p7Lf/sWhpXElJvHsXX5ZhVkajUSIfeH3wqPPSEkDnG
	Ag/cT3KbEhRjuO/6qCBViykB1Acis+2P6YksV2Pp9gs7/VqrBD5OJyey5Q8JC+Pz
	+efMF6AnN7xEYQ6h8hZzO/as0ULMceSmufw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee89117e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 13:18:47 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a7d3639e1so751170585a.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 05:18:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796735925; x=1797340725; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kyY+eElvm32QA8bBHsBYi3c/ViAqnkBzco8IBzrwOHg=;
        b=RvbDFlc07kSnhlYwrS4G5zm5s409OC7v32QS7Io3mzPOi4EnMMahuNP7negwHTB97A
         g0AO8+mMGJDHtKFgFuv5TOrIzlgD68chtOxqnq0eYk6Fta4TQ9pD7Y4lF2FRaCPs9LsM
         8eQo9TIogPkxKIkW4yjr9YmE3a1Sh4qWahDhXc+zPj4HyCfGDo/K2C816yhQaTBWBt8l
         JBQXA+ZOWMGjWoMXfkusMwozNpcgSneuBbG7q4ic1bdo0KvVZPJx8HWx5h/467k5DFQY
         FMVFtgKnKpsd7evE9+KDADSupk2wCJxqq9G547IfWZnjlrYPmPUwSr/ZqBBxFe3VCoc7
         KcIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735925; x=1797340725;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kyY+eElvm32QA8bBHsBYi3c/ViAqnkBzco8IBzrwOHg=;
        b=EZEYyIl8JCysEXcuDwAX6uyeCliEsNTQApGIY2ZlpFtrv9Eod/Vl5dGkvkuhqGYfVA
         QIM3TlBdFIXkeYR2Q5ssHtJ6Jkw1+qCmMN/qFNVo2o9giwQxqYdRdxx1+vv2h97yosUs
         R5QArdgsbqrfNY1QNL9EgAX0DtmNu6ao/wVsxeVxPHrC/kRsII0gzZMC9e/x7dA9YRl4
         7tgvNRnk7JhSXZPtznyvsahEb8L+7TKvUJvm8+U+Ia3Ufm7RIH6rKRWigCbp0ruXGIbd
         V0H3jGcfN5ZKmcjK9O7bO8TvsR99cOcatvbXkinl+RpksqkOgKQeFpzDyJ52+w/QrP+C
         tIeg==
X-Forwarded-Encrypted: i=1; AL+hErG5wRR8oO1Yy3Bg+EyNlHux2Sv6LE0pmzPJz6Np0StPCmAx7vtA/CYuRa13lQR0B3k9+gQ5m6N842MRXK9mVN/w@lists.infradead.org
X-Gm-Message-State: APuU4Z/svALtK5sRTXfwnOK4rAXOCNMwu8xQUHT+ikrYhzAQivWmT/zZ
	tssIN/17/zHyWbPUTkcUR+cGBD5g7xziVRd7EPyv7lgIo1mZ6z6uwK4HxLPMzM2hdDvVQQ5m+Ge
	IPeNDnNAmVS1Mh4O69wmzbdryJmPRQjrJLyMRD8ffzm744YxNOOz7dhDm0SFEKTtuKoGpKbD8tJ
	3MjA==
X-Gm-Gg: AZFdTZeUR3i/ZBn31Mbc/WD6kM2WSQrZyznCw0yIbCyDpUZACjVXgQxN2fge8OxYyIE
	YLj4rfMzwO/RB+8uQPzDzYVkE09bBFvYeW38dc3729vQrueWYW+G9Fuf5SSjVepobrZ6u0bGFMW
	tDfQ76W4l9bviZwUcfNeqruIVUSmDOJYG/DdnPrHRowpCUys7SI8FGX/ChEvvvNEpfsBCssilX0
	OqXNbMYvirVPaxqfD4lMC5YS5zAvxFJYA5mbn0Ri4vcE5stQJL5B9F5L/MgFbfybSIIIfGU6PZx
	c7hn85OMP8i7VnkMHUe35zBKcCjmRgrwBlBmp527srpCEl7SUGUyUpUZAXNFYiTlJhE68Ihppv2
	lnE7fQWTEIjEgz0qPVPGbAdDIyuad5sW7YvO6vwDbg9JoUqlhpAl9CsP3rP5cIEjAta20aIZH+O
	euP3PXdAqXfS2PG7UH+JDs7rkZSHAfGBY=
X-Received: by 2002:a05:620a:2702:b0:93b:e5e9:23d9 with SMTP id af79cd13be357-94a827d7dabmr2055747185a.23.1796735925553;
        Tue, 08 Dec 2026 05:18:45 -0800 (PST)
X-Received: by 2002:a05:620a:2702:b0:93b:e5e9:23d9 with SMTP id af79cd13be357-94a827d7dabmr2055742185a.23.1796735924992;
        Tue, 08 Dec 2026 05:18:44 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037728e0sm42154681fa.7.2026.12.08.05.18.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:18:44 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Cc: Geert Uytterhoeven <geert@kernel.org>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] driver core: fw_devlink: Print supplier's fwnode for a pending sync_state
Date: Tue,  8 Dec 2026 14:18:28 +0100
Message-ID: <20261208131828.68566-1-ulf.hansson@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: Sz9fjNMWkDiG_iDIiZd8EVaKCwmk9IRI
X-Proofpoint-ORIG-GUID: Sz9fjNMWkDiG_iDIiZd8EVaKCwmk9IRI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX1AjZiTz+tEP7
 2fFlK+Ki+L2qJrS0rvXsESOKhIeT3sdCJQXxiDigVZWbSoWBxgUsaEEfAfVjvCaW4GkUPI2nksm
 0LZHdNr6bocOWZvIzsx1P3LU0TsdERiVu7Mpg7+U0p7ywAVKiPPToNFFlvSBJPG6Vhz+F38ZQbp
 Jmvw6cPrPiVZhVuqfroFJ3cZbanbZD34qnbJqzMItxv5zXXC1ryosfJP7/Im18xh8FPhypKYk2l
 tVUqp+ToNAIgmYIMT+5W4sswOsfZQ4yK+bSUdb71BJhT1oVh22iNGdUsvWFL16p3j6ZQgP8QxoH
 dzm8otR0SGcACL4huq5Bz/NlyLItZ4GZRY8bfDp/8w8L+h+h/qz9nJe8EUmEXa5og3hMt5i+Bp+
 usxXM/NaddeNlUb1Yjy6BskOmU73w8PyQJYjQD7baq23INVMtPcpYH5DNbTrbuXObZ0KAHh0l4s
 KR9JkVJVv2skp5T/kxg==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b1803b7 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=BbXBxWs0C9zC-EYhXv4A:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX2lrUtsnuXpsR
 6SIyBS7uctbSEJ5lp1yK+vLCuzSBhi8UvGkyFZHBVMglnjsfG7soQbA3hGvNmQuviFdfeb3jHZe
 0opr9yEZNy0abeQa1ghRntkWf0oAmdg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080045
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_051849_217632_E7968276 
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The message that is printed when a supplier is waiting for a pending
consumer may in some cases be misleading. More precisely, when a supplier
represents multiple providers that share the same OF node, one expects that
it's the provider's device name that is printed, rather than the supplier's
device name.

Unfortunately fixing this accordingly isn't straightforward, as we don't
know the provider's device at this point. Instead, let's improve the
situation by printing the supplier's fwnode, this should at least avoid the
confusion.

Reviewed-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
---

Changes in v2:
	- Moved to fwnode instead. - Saravana.
	- Updated commit message and added Saravana's reviewed-by.

Geert, I didn't pick up your tested-by as the patch is now using fwnode instead
of the the OF node. If possible, please re-test.

Kind regards
Uffe

---
 drivers/base/core.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index 44f79f427b6b..9ac1f18c6b2e 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -1856,8 +1856,12 @@ static int fw_devlink_dev_sync_state(struct device *dev, void *data)
 		return 0;
 
 	if (fw_devlink_sync_state == FW_DEVLINK_SYNC_STATE_STRICT) {
-		dev_info(sup, "sync_state() pending due to %s\n",
-			 dev_name(link->consumer));
+		if (sup->fwnode)
+			pr_info("%pfwP: sync_state() pending due to %s\n",
+				sup->fwnode, dev_name(link->consumer));
+		else
+			dev_info(sup, "sync_state() pending due to %s\n",
+				 dev_name(link->consumer));
 		return 0;
 	}
 

base-commit: a171744d9ee20093c44ba17fbf1928bc8bb427c3
-- 
2.43.0


