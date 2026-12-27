Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60455606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 18:02:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B40U3nWi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H4Bv1+ri
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2zkXqrOhTn+OcZtuRtULClYTGT9wBFGVu4hlgflMvX4=; b=B40U3nWiATLAWw
	ZwcCntrbRVSJIBMYPFgC6XN49E1qt9b3SEoiYJfwW3IL8pRRQ6ktyE2KaOPlUiQcXIYao3SPvRZQc
	rFW3a4j9ZMLiSEw3yATFZYPNVtpwvZspGyWatfexOz61lpL3zTuZcubSXhs8EKNTZqTNIoN+Pl49j
	Mqef7UjIJRg0eN5f+Ltl4zxmMyrT8hJDTuClBu+u1dSVeI8IjRzX2zzPPPYeNxPYi943icilWZEei
	R0HRti13rmoWCPAQS70z+ZrsPLU+8EO5Ail1XqhRQnpqtXTBcYRJ2rzT6JkEWEA6cNXE25X7UniUf
	6K737ULVXmo1KXAby+Fg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhsZg-00000001B17-10Ln;
	Sun, 27 Dec 2026 18:02:28 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhsZO-00000001Aq8-3iBA
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 18:02:14 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-38d03109f4cso698517eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 10:02:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394530; x=1798999330; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2zkXqrOhTn+OcZtuRtULClYTGT9wBFGVu4hlgflMvX4=;
        b=H4Bv1+riFzUSgQXU5goycx0ZbvJt5boKYhYeXUSGVY1VZq6hOG6Y1FYaU/L4sAYRCQ
         lEFwk/+MPCm+L30rZNZU+JYtgxEDxA8qS+CPSDRUrLS0m6UR8XJvLYgrf/ui6hZcnXX9
         hyGGEPliaQv0/Ca6pqSzlIFKrhvtb9NSRK3P6oI+6uo0ZaJiSD/7Aygd4fu00F2y/U9n
         dizW4wHQJcHskQaUWT6eLY8Q3ulbFfwa9M2JR6JRJTXXvzvjkX2rYWOhsVezfC7nweMO
         +duD9TQEQZ/FFq2FsRtygtUzAdodGFlB2R6QcxszeXNTciYOV4J6nZeHmAUpl+OmPvJF
         FF/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394530; x=1798999330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2zkXqrOhTn+OcZtuRtULClYTGT9wBFGVu4hlgflMvX4=;
        b=UkiChoxC2FCw5yWxzLp7Qg/ZB6aNeH+zet8FhNU+HdZ9Z9eUciKlJ4MoKpsoX1Ka0C
         3TD2Dt6nX65DXvglQtMIoLXVmre20t7TqyEWi7bBdWMvY2DWzKVRD9Wd3Tp54OuDBRBt
         lOKKgozpkonrNujcvbiczfeq3l0IW/gXvlA6K7I9OT7gZYMDUeOinalEvZtUknJXJhOm
         Ec5toR2DROYhBFOaI3jlvld6EmXAaqOXEywYCamO00gXqdDLmi9qCful+5NcsCYlnuMZ
         p4OvndnJxLnqg72x3S7S4iym+RfJBI4Y21ooD4EJy4C3GwLFjgYiibRAcZfPkwN2hAF3
         SO4w==
X-Gm-Message-State: AB4q+uHPGVjI9LIJtBBCswjpHIjMC68qgsG0kXLEF9FInsXwSamknE79
	4KL1Wp9Yc7DSs0ry4BVf8lfqQOzx0B3BTCtwylenBS/kfMro5Si1q0Ij
X-Gm-Gg: AZFdTZeYQcOi0/2Sc6eC6nMHTKgc8iXe5a/8qJUVS7/MZNPXwcFhBL+W9F+FyD512I9
	2skXqDY6WiiCbnwkEpYSHE/fGYfkPg91x17B+iM94bnF8fIkhrjpjWHPIW/gmOhfjy0/S5OJSbt
	fVZys15hQp9amkudTvPNmHXQz7h8rtypeq7nr5+Y2j4e18N8wUQ+vXs5V8629YIoOdNO3+eCxHq
	wQhyWJT64c/WI5W6Uvxn3eNbRyakuxqHUb/u/RI+VDAYPSODT/VgeUA+e9c7acyNFJdG9hWFX6Q
	Mf1HVeQTvp2Ldc8jEI5Rqj8uiuFQaQ9OqWzn5FtAGTzBA1MiFotpRnKuFEKbFZlLaZOxv58NTr9
	FaZTMf8QmqZy30IP7JZquOlX9BXFVZU5MuplWs5Xh7kPOS58OOACuBQvqkDBVXAti5yzjOU91C4
	BAIXfs5YnDcD9vbOiyeaopTRgBm+TRa7tl9yW8S+1GWpow9U2+lUIdbVu7gWuG/iubouBQ57LgC
	2PTVArJZ4K2QYPFb16wdLbzn92D2S8XC5uZj0I7fr3e8eg0rOA0gTrZM+sHn5Tp39rGlNHehfNh
	t5QkR8X1gKJPvsq+eCidf08i2WEl1ot4msGGBXAD71heLk5ghaj+1/4G+fnk5mFB0hoOyp++bE1
	S
X-Received: by 2002:a05:7300:546:b0:389:c26b:7cd2 with SMTP id 5a478bee46e88-38b27827efemr26813963eec.28.1798394529573;
        Sun, 27 Dec 2026 10:02:09 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm52638819eec.16.2026.12.27.10.02.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:02:09 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	netdev@vger.kernel.org,
	Yanghan Ye <yyh94306@gmail.com>
Subject: Re: [PATCH net] net: airoha: ppe: filter shared GDM port MTU by PPE
Date: Sun, 27 Dec 2026 10:02:03 -0800
Message-ID: <20261227180203.75095-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225025717.103336-1-yyh94306@gmail.com>
References: <20261225025717.103336-1-yyh94306@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_100210_963380_0CAAFBB4 
X-CRM114-Status: UNSURE (   5.05  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Please disregard v1.

Further testing on EN7581 showed that the ingress PPE checks the
MTU configured for the egress port. With GDM2 as WAN and GDM4 as
10G LAN, v1 programmed the GDM4 MTU in PPE1 to VLAN_ETH_HLEN
(18 bytes), so WAN-to-GDM4 traffic still failed hardware forwarding
with EXCEED_MTU. My earlier register checks only verified per-PPE
isolation rather than cross-PPE forwarding.

I have posted v2, which programs the egress MTU on all PPE instances:
https://lore.kernel.org/netdev/20261227180136.75068-1-yyh94306@gmail.com/

pw-bot: superseded

