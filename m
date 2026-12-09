Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7126B606A6BC
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 12:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vxsB6yxq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=J8efWF8Z;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=t+0RvrnL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7NKyTfB+SE+DGjGgWfHEJYeQMhiBxXn6CAqINKLX0fg=; b=vxsB6yxqOUsl0f
	uH42iTxhso5m+99qixla7UdkRr8NNv5QsMrWAPYrvirWrDC7fjAG3QgqCMjtuuCxztB58kuRSy3X7
	TTcKQ7lhRw90Legf029aL49a+tK96mX6z19IK7N2+50/FCB8s8n1lrJAtNSWdBgF34Cm0B5vsu3oO
	JTHl4MsS6QB+wrITTTu0+pgHIOVbwDvGk0NYtlZIC89KiD23Xn2EBJksK94G9fORFSHvvsS96QILH
	drFiWOfdIGP+0LO4SPoMfeXNl9rpWv+4iooUVNx/4Y5E1uPUJ5c0TwZFNFG0M3mZ4eY+VuUIaVgPO
	ERhtrQTM/xMg97aFlQKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGeM-0000000By3y-0b0O;
	Wed, 09 Dec 2026 12:19:58 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGeK-0000000By31-2GgK
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 09 Dec 2026 12:19:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=7NKyTfB+SE+DGjGgWfHEJYeQMhiBxXn6CAqINKLX0fg=; b=J8efWF8ZJQ0iPJyTfaxXCsvZmF
	IGRdicY3BArhXoen1fjjgmclPZ1ngNDYB9g0EZavhqy2VjYVTZwh5tcAa1dg2dB5cVfI1Id+aPOBI
	jOx9uEJq/EcNiOS8vSxFX9gfpeHM5VDUgIKzcb9yCnAPqz/8nj9Btood8d2c87SKNyTcfZ/XzQzRQ
	rPCP5ES5OFBOk2XAQLRtpqDj21X1i34qAU3Latz7HGJcM8q+cxhIUDBbOvSTGZbJujB4o4mu+gRjC
	ioLoQdw+h9Dz8YYZ7wRfpAXBuB6FQhRUW06WBu3oE8rqhjaeOnj9fYSF8sIKLWFK28TBjogntowRS
	oJivE3Og==;
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGeF-00000000fso-1Rsb
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 12:19:53 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so6007095e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 04:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796818789; x=1797423589; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7NKyTfB+SE+DGjGgWfHEJYeQMhiBxXn6CAqINKLX0fg=;
        b=t+0RvrnLgp9IsJPZI5Qb5WtVdF96xOEpfaRvf+i58CK1JtRWpBJ8mC9vONTdECk0an
         2Sa83kBMMTZnozHRVyodkdkFsoIjR6Q2ih4O8QoT4HjpYLoqP+Xq7YaB3u/+1n92UppK
         MjZdNhD+vAVGH4byLrStvEbZj7GbzvZxiNixLYPHG4NeiwlAT8rxSINUZqgFth/ofbHr
         YQnIzOU81fiwEP7GnmWajgk934uiBQKoBUbRqhvy0HLEV8IY35TaWAZUWACKD2yGXVT9
         1G+ca+7XhGzXt1ozngPyS09BdUG2JnxMdbZ/8x6aHrJSKwoYs6mvD7kZJwkSo1ZEKJhv
         VBiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818789; x=1797423589;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7NKyTfB+SE+DGjGgWfHEJYeQMhiBxXn6CAqINKLX0fg=;
        b=jO2RR+D5wgCoa1jvm34kBPEYozo1UASZiVXHzLYkUNXvl+pFPP7xqPtbM2A02/QcyB
         sz7Yi4YxsLS3A4pmc/9/MloeICKrR0HxGjbGNvWnngX6hGIEHOpM98hSi/8nWZ18eEEu
         /GmyvzQfoNuXZkKZq2mLLV6sTmYKm6xQzHhq56cBbgjyPO8lho/mg5D78+eeKf1Zd6Eu
         sgwQhtipvOz/gQrQm3m4Lbq1bamqNa3i1DJ6FIDZCQ+0Tlp0r0Ql+Ojz/bv2s++R9geB
         SnPqj2nDuhrTHAFneUka4uGSS/VYKPEXA0S6rerLaT1fA3n3VLaULh+v4nnJNhtUfvzS
         szaA==
X-Forwarded-Encrypted: i=1; AL+hErFTGNLV/Biu7CYMYXQhm40EdXSCpzGqsnDsGGzqY6xrjxT2jN9JfpxXXJnQkDJq6EtPMNUrdjy2BRm0OcK3pjN4@lists.infradead.org
X-Gm-Message-State: APuU4Z9I+wNg+iXx5jDWq4rSArk1zHzIhBKzT3SzqKg6dbQh6uUhhhO7
	8K9Q+CjRvd6nbwbpZJtDJtgqszbTmbp4sAjd8kwzBfpTlXANt9UXEWpm6Vyr/5W33LY=
X-Gm-Gg: AZFdTZecAEhwEL2ql4WKNAdbGs8UZiilqhhzZeQyTsguTfsL2dR4khNtWzlKnUXmJN+
	ZJ8U4TR7777xYKrgFog5WJno0+ORiuSF2r06OWK0zPPgBjAoWce7n+SUK56Twr9exLaKrXuQ2CK
	mEqxCVxjvPMdqTBpLFc7by4wlSFktujKqfYNGV2C91vSoqu7/rksXUXJ/KjmZQ7VUD/8aIXiGaT
	LABwl7I3UC/1EwJYHiS7uZ9vawsK+GZ/Rdq22sRBCt4pmlPR3ChEiTLKbQSA8vr1YzIfAnQqlJe
	HsCNsx3WDvVODv8iylO3rhISO/GNMPrK0ZQRwDPm5BykTZImQEGJu9cs3XGAWuwhSfvsqSFptnK
	fthlSlu4X8Fk5f/CPkz+PkDPyyAsfY1BwyPFF0gGL+UQfhLhnpji1HFYZsX8SpRL2WZZYAGBg5g
	C3pHisJ20pM4NiXncoBnpUVqW37myaCx+X3UfItlC8rohU6qdC/pnxdFhs1BTDxpijn84cGITGK
	IJgVxpTh2PWuOtS5pojY2qmWadu8mTu46N2zKUdnllpXYC8CSN8xzLjzOvudry2j+/BeoSwf848
	0j2h90gn+Su37I0rCASFfksHOiKZ9WWKmdhSHPdhlXU8bPabgUzxxQLvqM6m7N5HGWI6iaA4etE
	iG1lIHw6b9QUKxwaZQ4niF1SmZZMuw2MjJIFswR+U5lqQMR+ll1u36VusqEb/fSLmwM8oc/Z7gh
	euAiLziRRNI5bnDA==
X-Received: by 2002:a05:600c:3b07:b0:4bb:a5e1:720a with SMTP id 5b1f17b1804b1-4bc0ed1901emr51095245e9.15.1796818789221;
        Wed, 09 Dec 2026 04:19:49 -0800 (PST)
Received: from aspen.lan (aztw-33-b2-v4wan-169864-cust3247.vm26.cable.virginm.net. [92.239.204.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm436587f8f.15.2026.12.09.04.19.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:19:48 -0800 (PST)
From: Daniel Thompson <daniel@riscstar.com>
Date: Wed, 09 Dec 2026 12:18:08 +0000
Subject: [PATCH net-next 3/8] net: stmmac: refuse to reinit queues when
 taprio is offloaded
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-stmmac-xgmac3-dcbnl-v1-3-f3b1ba984b65@riscstar.com>
References: <20261209-stmmac-xgmac3-dcbnl-v1-0-f3b1ba984b65@riscstar.com>
In-Reply-To: <20261209-stmmac-xgmac3-dcbnl-v1-0-f3b1ba984b65@riscstar.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Daniel Thompson <daniel@riscstar.com>, Alex Elder <elder@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1326; i=daniel@riscstar.com;
 h=from:subject:message-id; bh=YcpBB9+gh3PAW5Z6daE0f2bcW6cPp+0vumpQ009C3Zo=;
 b=owEBbQKS/ZANAwAKAXzjJV0594ihAcsmYgBrGUch32PUUFH9aqgtJzXHuedoL51LjCgszMCb5
 hkebS8oj+uJAjMEAAEKAB0WIQQvNUFTUPeVarpwrPB84yVdOfeIoQUCaxlHIQAKCRB84yVdOfeI
 oVU3EACki/cwENydhkEAajRjDQLayMXLina0U5OMxqDrPD49VgwowC/qMh58fgEc8cyIA8J395A
 GPzaNPLAah0E7Ix7ujTQBZdJ0t+D60CBD9tsudfU6yv6nIwoSDKofmZp0mKdo1mMH6hbKBNbsrq
 Z5vDbRVvwCalPDOjeSuEDisDCWAmsRBZUiutwwTcVpIeyOS8WCKTVGnHCQfwx0jp00iidBVKTjR
 b0Wa2GKHIxqdQAhdc/8gETjbf3dq73cJka+EwNovN0363fucMvmcPANAbwwruRKhesMOn7fq1n2
 nI4OZ6E8jXUKZXdCziadFj95ThRP8J2SyrgsSRvzAazGSva0tZnmfJP1v8BPPZGwxbdnZMZHQBr
 hAydQZpVd0uHepA5B+S7NLp6eSUAh7rQNpPOzIJEl7NH8IJAn108lLbsHE69gt44/DWJGPx0Ruw
 5aktmW886ehFPZob54se612/DkMD21bepgXKLgVr9YQS8vAXzClVOkBv3ITkV8NMaMeJwx3mOSG
 7VpVuZvKVWOcFZcR44Hos/mTzZYswsSwyr5u0gKypGtpADvmvdqjsc6hp2VWmbi14OsYGScW9HQ
 4xuSPTVRVIdUNcK9T+nTQUVHR/lZ+afAjOwmIR1g4fTOT9fm22m4sAs+iOH372LFUWfagcC3Vm2
 Jq070k212laXcGA==
X-Developer-Key: i=daniel@riscstar.com; a=openpgp;
 fpr=E38BE19861669213F6E2661AA8A4E3BC5B7B28BE
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_121951_538395_A35365F1 
X-CRM114-Status: GOOD (  14.19  )
X-Spam-Score: -0.2 (/)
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

Currently it is possible to use `ethtool -L` to change the number of
queues even when a taprio qdisc is offloaded to the hardware. Changing
queue configuration make running from a bad gate-control list very likely
(or at least it would if the driver reinstated the GCL during the imminent
link down/up... and that's about the change).

Block channel count changes for as long as the offload is active.

Signed-off-by: Daniel Thompson <daniel@riscstar.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 41cfcbed3ebf793a5f9c9f23f773e34dd16b2b3d..7b5f393c0e7948f9c803fe35a74d8f0e39ce65d2 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -7916,6 +7916,12 @@ int stmmac_reinit_queues(struct net_device *dev, u8 rx_cnt, u8 tx_cnt)
 	    tx_cnt < priv->xmit_qdisc.num_tx_queues)
 		return -EINVAL;
 
+	/* When taprio is offloaded then changing the queue count risks
+	 * orphaning the GCL entries gating the removed queues.
+	 */
+	if (priv->est && priv->est->enable)
+		return -EBUSY;
+
 	if (netif_running(dev))
 		stmmac_release(dev);
 

-- 
2.47.3


