Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE187606A681
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 12:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KrFCIg7W;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWu6Gmzd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6k5YBHJEWY9hmZKicd53qMwjrCSQnNXbbKzZgYg81ms=; b=KrFCIg7WaXNB/C
	p4lpzz8aTWC51X9fjnrF7jy1w+DHcFQw1YzpYvHhS7RaUycc97Bh5HydXSPIDmC4SnCppCdeBLkiB
	a+ubUrnt753Sht6UZLz6gwTF7/REFoeObM+ff8FMeIWlccSl/vmV3A9x7XP8CME6gzMAJgDb63AQR
	ekWCU+LsKqetugOWle76Fz3pp93ut7PstN5Zvf8v6oHzQf1DOEtYlCVRi1aDtNOb/5hQ6p0Dmnp3H
	WWrfWqzwhtEgJ7k6rrMPPNuxobGHqECERevQKau9iVkoXRzIUTdLtk5gKB1ddWF1KnvuE+Bx8aD3o
	zo315oV3Si30WIHlDA+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYj0E-0000000BP2i-3KQg;
	Wed, 02 Dec 2026 12:00:02 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYj0B-0000000BP0m-1CZz
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 12:00:01 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-38692f62b22so2649736eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 03:59:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796212798; x=1796817598; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6k5YBHJEWY9hmZKicd53qMwjrCSQnNXbbKzZgYg81ms=;
        b=ZWu6GmzdrXvUxyGCry2mGbEBP8axf0I5rQTUmXVuyjhR/KVpzUyu+C4p1RcNjnpMud
         CTmzfuexlM9q7tL8OG/ZzWQxujqdFTAiXqefldPoPC7NHH1S1TBSQ0gmOGDkAljgsCoM
         e8/ao8YEEARmggiZb07eYOJEDm1vDSDOAqkue413Gtavik8Do/k62b4g/Qea1tZS6on+
         G+yJzrwdK1YKPI8KjIImFFpCAd5wRPHz2rtQIP9fxYs0Qk912CGiYTTbqCPQkLVtbmJC
         Svo8FhUZU8QxSexUedleiCQL9HxD+4uLrihEP/FGRrE12/R5hJiVFS9nPq9/Y3REauIr
         SF/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212798; x=1796817598;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6k5YBHJEWY9hmZKicd53qMwjrCSQnNXbbKzZgYg81ms=;
        b=AGzXEvjf/MUuVDy9oetMzNlNn+kRxjz6AiaLS9Yf8o7OJ+V8vqXq1sHPu8XcYXy/lG
         riG88Y7Nv/A1y9UHftZ+Q/5vTime/qtZ8pqr8OV3HfQg3QMuzmjmfn8C8b9bdaibSUB/
         xj5kNqQLiCqHY2lEejB56EdzndAGpR+sBETlq/QypVhFyqWPKsknsn0wUJ9Or+bb81Xt
         TgTeFv4/MZvKDRUQ9Zad0Qck5Wc1Y7Q5XuCYf4aYZObLZtmelIOIdKx+blf4DtQ/NnFc
         Vrlr0t1mdIvvcJkiBGJbLit1v8hruNdSPwnfmXEUe0sZuwlUI9FqiuHVnLMBHJulRX2P
         j9pQ==
X-Gm-Message-State: APuU4Z8nYyImkI3YUBWJDOBj4sZDD9xnmTG3x/mt7tAf8QezttTy/+ja
	O3GSClUVb6X02Tj9yDlq8KhX9eAZ2iEmOUMjm+LI3CgumXA0YHdefCn8r84cfw==
X-Gm-Gg: AZFdTZc3Iu3aaFsYc78Mlll+oD2uA5MfYZ0iQGaPwBPeUFmz0J0QislEs6/yhyXi9Rs
	BZXWtT9PeIrQUWA3oinYDRgbHUHbCew3870drgqPzjpm3VHGBXXrKhpYQVl18LvFLAH5fE1byrR
	kEK36dVUK2aGnC535gJ8MytWl5yawzMZ/jwAWzm4lqfDVkdLavrPl+TjqW2xL1UPIvRhjBMKra+
	40puH82u+kmiULknV7wNHj/XscXmKMM3eqlcAI2tELDrioQduiDyK5UuOZDEw0/UqwqVzIJRiqz
	MLobWxrvt5jkRAKf5TLBQTaOUScpdPe9ztqk6hyq+IjFHMfgAKLFzny1I7z/bO9rNpei5ovM3Jt
	43LpH7rjitUF+G0/XeE+yC5+d3tlksxb776niguMtmJswKvcPsSWRQzFEWofDQt+ysgSLHy4k4m
	I0A/XwvZmtZig1PVRt5mc0KEubBQg9Vs+cIF1/cV8jDGkRg92UsPXFd5ToBarrkqUmWt/s4OP0V
	JwLxabTyZlUGdiPUF0p583R06cgX0rkg7GPoeLmSl5/HBvLCDmEfDeI4eEeTw6mc5o0ctavzcaF
	Lt/+6yysAe8QsVWemS7Rq1YOQ3WcG6wNA4k4apsTXdtcBEV4il/oFwlR7L+g9TqaaPntUaGN9Q=
	=
X-Received: by 2002:a05:7301:f02:b0:384:ce59:5e21 with SMTP id 5a478bee46e88-3856f6503d8mr37149250eec.32.1796212798217;
        Wed, 02 Dec 2026 03:59:58 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm149837317eec.11.2026.12.02.03.59.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:59:57 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: sreekuttan2156239@gmail.com,
	cix-kernel-upstream@cixtech.com,
	fugang.duan@cixtech.com,
	gary.yang@cixtech.com,
	perex@perex.cz,
	tiwai@suse.de,
	sashiko-bot@kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH v3] ALSA: hda: cix-ipbloq: Fix runtime PM handling on probe failure
Date: Wed,  2 Dec 2026 11:58:52 +0000
Message-ID: <20261202115852.2662-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261202103518.4945-1-sreekuttan2156239@gmail.com>
References: <20261202103518.4945-1-sreekuttan2156239@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_035959_325226_D8A8E54B 
X-CRM114-Status: UNSURE (   8.09  )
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks, Sashiko, for the detailed reviews and feedback. 
I also appreciate everyone following this patch discussion.

Honestly, I've decided to raise the white flag on this particular 
patch for now. The runtime PM and device cleanup interactions 
turned out to be more complicated than I expected, and I don't want 
to risk introducing further issues.

Sorry for the extra review traffic, and thanks again for your patience 
and guidance. I've learned a lot from this review process!

Best regards,
Sreeraj

